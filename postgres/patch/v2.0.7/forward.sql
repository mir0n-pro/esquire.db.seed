-----------------------------------
-- project:	Esquire
-- version:	2.0
-- Copyright (c) mir0n 2000, 2001, 2026
--
-- file :	postgres/patch/v2.0.7/forward.sql
-- desc:	Forward migration to v2.0.7 for an ALREADY-SEEDED Postgres database
--		(the baked seed runs only on an empty data dir, so an existing DB,
--		for example the one on OKE, never receives a create/ change on its own).
--		v2.0.7 adds the user group:
--		  1. ESQ_USER_GROUP, ESQ_USR_USG and ESQ_USER_GROUP_LOG, with keys and indexes.
--		  2. The kinds 60 and 61, the permission 60, its flags for the admin roles.
--		  3. "Demo User Group" in Company, with its members.
--		  4. DB_VERSION -> 2.0.7.
--		An audit by triggers needs triggers/esq_user_group_briud.sql too: run it by hand.
--		Run it before the deployment: the v2.0.7 services read the new tables.
--		Idempotent, re-runnable, never reseeds. Mirrors the fresh seed.
--
--		Apply on demand against the live DB:
--		  psql -h <host> -p <port> -U esq2025 -d esq2025 -v ON_ERROR_STOP=1 \
--		       -f postgres/patch/v2.0.7/forward.sql
--		For OKE, tunnel first with k8s-oci-compact/oke-pg-forward.bat of esquire.pacman.
--
-- 12/27/2026 mir0n v2.0.7 created: the user group: the three tables, the kinds, the permission, the demo group; DB_VERSION -> 2.0.7
-----------------------------------

\set ON_ERROR_STOP on
BEGIN;

\echo -n 'ESQ_USER_GROUP\n'
CREATE TABLE IF NOT EXISTS ESQ_USER_GROUP
 (USG_PK BIGINT DEFAULT 0 NOT NULL
 ,USG_ET_PK INT DEFAULT 0 NOT NULL
 ,USG_NAME VARCHAR(50) NOT NULL
 ,USG_ORG_PK BIGINT NOT NULL
 ,USG_DESC VARCHAR(1024)
 ,USG_CREATED_TS TIMESTAMP DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC') NOT NULL
 ,USG_CHANGE_NO BIGINT DEFAULT 1 NOT NULL
 ,USG_CRL_ID VARCHAR(64)
 ,USG_REQ_ID VARCHAR(64)
 ,USG_UID VARCHAR(16)
 );

COMMENT ON TABLE ESQ_USER_GROUP IS 'User group entity';
COMMENT ON COLUMN ESQ_USER_GROUP.USG_PK IS 'User group primary key';
COMMENT ON COLUMN ESQ_USER_GROUP.USG_ET_PK IS 'User group type, reference to ESQ_ENTITY_TYPE';
COMMENT ON COLUMN ESQ_USER_GROUP.USG_NAME IS 'User group name';
COMMENT ON COLUMN ESQ_USER_GROUP.USG_ORG_PK IS 'Reference to organization unit (ESQ_ORG). Foreign key';
COMMENT ON COLUMN ESQ_USER_GROUP.USG_DESC IS 'Entity description';
COMMENT ON COLUMN ESQ_USER_GROUP.USG_CREATED_TS IS 'Entity created timestamp';
COMMENT ON COLUMN ESQ_USER_GROUP.USG_CHANGE_NO IS 'Change number, raised on every update';
COMMENT ON COLUMN ESQ_USER_GROUP.USG_CRL_ID IS 'Correlation ID';
COMMENT ON COLUMN ESQ_USER_GROUP.USG_REQ_ID IS 'Request ID';
COMMENT ON COLUMN ESQ_USER_GROUP.USG_UID IS 'Update initator user ID';

\echo -n 'ESQ_USR_USG\n'
CREATE TABLE IF NOT EXISTS ESQ_USR_USG
 (UU_USR_PK BIGINT NOT NULL
 ,UU_USG_PK BIGINT NOT NULL
 );

COMMENT ON TABLE ESQ_USR_USG IS 'Many-to-many reference ESQ_USER - ESQ_USER_GROUP: the members of a group';
COMMENT ON COLUMN ESQ_USR_USG.UU_USR_PK IS 'Reference to ESQ_USER. Foreign key';
COMMENT ON COLUMN ESQ_USR_USG.UU_USG_PK IS 'Reference to ESQ_USER_GROUP. Foreign key';

\echo -n 'ESQ_USER_GROUP_LOG\n'
CREATE TABLE IF NOT EXISTS ESQ_USER_GROUP_LOG
 (USGL_ACTION VARCHAR(1) DEFAULT 'I' NOT NULL
 ,USGL_PK BIGINT DEFAULT 0 NOT NULL
 ,USGL_ET_PK INT DEFAULT 0 NOT NULL
 ,USGL_NAME VARCHAR(50)
 ,USGL_ORG_PK BIGINT
 ,USGL_DESC VARCHAR(1024)
 ,USGL_CHANGE_NO BIGINT NOT NULL
 ,USGL_CRL_ID VARCHAR(64)
 ,USGL_REQ_ID VARCHAR(64)
 ,USGL_UID VARCHAR(16)
 ,USGL_ACTION_TS TIMESTAMP DEFAULT CURRENT_TIMESTAMP
 );

COMMENT ON TABLE ESQ_USER_GROUP_LOG IS 'User group change log';
COMMENT ON COLUMN ESQ_USER_GROUP_LOG.USGL_ACTION IS 'Insert, Update, Delete action code';
COMMENT ON COLUMN ESQ_USER_GROUP_LOG.USGL_PK IS 'User group primary key';
COMMENT ON COLUMN ESQ_USER_GROUP_LOG.USGL_ET_PK IS 'User group type, reference to ESQ_ENTITY_TYPE';
COMMENT ON COLUMN ESQ_USER_GROUP_LOG.USGL_NAME IS 'User group name';
COMMENT ON COLUMN ESQ_USER_GROUP_LOG.USGL_ORG_PK IS 'Reference to organization unit, ESQ_ORG';
COMMENT ON COLUMN ESQ_USER_GROUP_LOG.USGL_DESC IS 'Entity description';
COMMENT ON COLUMN ESQ_USER_GROUP_LOG.USGL_CHANGE_NO IS 'Change number of the logged row';
COMMENT ON COLUMN ESQ_USER_GROUP_LOG.USGL_CRL_ID IS 'Correlation ID';
COMMENT ON COLUMN ESQ_USER_GROUP_LOG.USGL_REQ_ID IS 'Request ID';
COMMENT ON COLUMN ESQ_USER_GROUP_LOG.USGL_UID IS 'Update initator user ID';
COMMENT ON COLUMN ESQ_USER_GROUP_LOG.USGL_ACTION_TS IS 'Action timestamp';

\echo -n 'The keys\n'
DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'esq_usg_pk') THEN
    ALTER TABLE ESQ_USER_GROUP ADD CONSTRAINT ESQ_USG_PK PRIMARY KEY (USG_PK);
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'esq_usr_usg_pk') THEN
    ALTER TABLE ESQ_USR_USG ADD CONSTRAINT ESQ_USR_USG_PK PRIMARY KEY (UU_USG_PK,UU_USR_PK);
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'esq_usg_ep_fk') THEN
    ALTER TABLE ESQ_USER_GROUP ADD CONSTRAINT ESQ_USG_EP_FK FOREIGN KEY (USG_PK) REFERENCES ESQ_ENTITY_PATH (EP_PK);
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'esq_usg_org_fk') THEN
    ALTER TABLE ESQ_USER_GROUP ADD CONSTRAINT ESQ_USG_ORG_FK FOREIGN KEY (USG_ORG_PK) REFERENCES ESQ_ORG (ORG_PK);
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'uu_usr_fk') THEN
    ALTER TABLE ESQ_USR_USG ADD CONSTRAINT UU_USR_FK FOREIGN KEY (UU_USR_PK) REFERENCES ESQ_USER (USR_PK) ON DELETE CASCADE;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'uu_usg_fk') THEN
    ALTER TABLE ESQ_USR_USG ADD CONSTRAINT UU_USG_FK FOREIGN KEY (UU_USG_PK) REFERENCES ESQ_USER_GROUP (USG_PK) ON DELETE CASCADE;
  END IF;
END $$;

\echo -n 'The indexes\n'
CREATE INDEX IF NOT EXISTS ESQ_USG_ORG_FK_I ON ESQ_USER_GROUP (USG_ORG_PK);
CREATE INDEX IF NOT EXISTS UU_USR_FK_I ON ESQ_USR_USG (UU_USR_PK);
CREATE INDEX IF NOT EXISTS UU_USG_FK_I ON ESQ_USR_USG (UU_USG_PK);
COMMENT ON TABLE ESQ_ENTITY_PATH IS 'Entity path: shared-PK 1-1 reference from ESQ_ORG, ESQ_USER, ESQ_ACCOUNT, ESQ_USER_GROUP';
COMMENT ON COLUMN ESQ_ENTITY_PATH.EP_PK IS 'Entity primary key (same value as org_pk / usr_pk / acc_pk / usg_pk)';
COMMENT ON COLUMN ESQ_ENTITY_PATH.EP_ET_PK IS 'Entity kind (same value as org_et_pk / usr_et_pk / acc_et_pk / usg_et_pk)';

\echo -n 'The kinds, the permission, the masks\n'
INSERT INTO ESQ_ENTITY_TYPE (ET_PK, ET_NAME, ET_DESC)
VALUES (60, 'User Group',  'User group')
      ,(61, 'User Group',  'Shortcut to user group')
ON CONFLICT DO NOTHING;
INSERT INTO ESQ_PERMISSION (PRM_PK, PRM_NAME, PRM_DESC, PRM_PT_PK, PRM_ET_PK)
VALUES (60, 'User Group', 'Admin: User Group functions', 980, 60)
ON CONFLICT DO NOTHING;
INSERT INTO ESQ_ROLE_PRM (RP_ROLE_PK, RP_PRM_PK, RP_ALLOWED_FLGS)
SELECT ROLE_PK, 60, CASE WHEN ROLE_PK IN (1,2,3) THEN 'Y,Y,Y,' ELSE 'N,N,N,' END
  FROM ESQ_ROLE WHERE ROLE_PK IN (1,2,3,4,5)
ON CONFLICT DO NOTHING;

\echo -n 'Demo User Group\n'
-- in Company (2), when it is there; a member only when the user is still under it
INSERT INTO ESQ_ENTITY_PATH (EP_PK, EP_ET_PK, EP_PATH)
SELECT 20, 60, EP_PATH FROM ESQ_ENTITY_PATH WHERE EP_PK = 2 AND EP_ET_PK = 20
ON CONFLICT DO NOTHING;
INSERT INTO ESQ_USER_GROUP (USG_PK, USG_ET_PK, USG_NAME, USG_ORG_PK, USG_DESC)
SELECT EP_PK, 60, 'Demo User Group', 2, 'Demonstration user group'
  FROM ESQ_ENTITY_PATH WHERE EP_PK = 20 AND EP_ET_PK = 60
ON CONFLICT DO NOTHING;
INSERT INTO ESQ_USR_USG (UU_USR_PK, UU_USG_PK)
SELECT U.EP_PK, G.EP_PK
  FROM ESQ_ENTITY_PATH G
  JOIN ESQ_ENTITY_PATH U ON U.EP_PATH LIKE G.EP_PATH || '%'
 WHERE G.EP_PK = 20 AND G.EP_ET_PK = 60
   AND U.EP_PK IN (8, 9, 10) AND U.EP_ET_PK IN (32, 34, 36)
ON CONFLICT DO NOTHING;

\echo -n 'Updating DB_VERSION -> 2.0.7\n'
UPDATE ESQ_ORG_PAR SET OPR_VALUE = '2.0.7'
 WHERE OPR_ORG_PK = 1 AND OPR_PAR_NAME = 'DB_VERSION' AND OPR_PAR_ET_PK = 0;

COMMIT;

\echo -n 'Done\n'
