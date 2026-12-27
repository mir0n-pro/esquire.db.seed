-----------------------------------
-- project:	Esquire
-- version:	2.0
-- Copyright (c) mir0n 2000, 2001, 2026
--
-- file :	postgres/patch/v2.0.6/forward.sql
-- desc:	Forward migration to v2.0.6 for an ALREADY-SEEDED Postgres database
--		(the baked seed runs only on an empty data dir, so an existing DB,
--		for example the one on OKE, never receives a create/ change on its own).
--		v2.0.6 removes the flags of the entity types:
--		  1. ESQ_ENTITY_TYPE: ET_ACC_FLG, ET_USR_FLG, ET_ORG_FLG, ET_LINK_FLG and
--		     ET_TREE_FLGS dropped, with their check constraints.
--		  2. DB_VERSION -> 2.0.6.
--		No service reads the columns, before v2.0.6 or after it, so the patch can
--		run before or after the deployment.
--		Idempotent, re-runnable, never reseeds. Mirrors the fresh-seed DDL
--		(create/tables.tab, create/tables.cc) and the DB_VERSION in fill/root.sql.
--
--		Apply on demand against the live DB:
--		  psql -h <host> -p <port> -U esq2025 -d esq2025 -v ON_ERROR_STOP=1 \
--		       -f postgres/patch/v2.0.6/forward.sql
--		For OKE, tunnel first with k8s-oci-compact/oke-pg-forward.bat of esquire.pacman.
--
-- 12/26/2026 mir0n v2.0.6 created: the five columns and their check constraints dropped from ESQ_ENTITY_TYPE; DB_VERSION -> 2.0.6
-----------------------------------

\set ON_ERROR_STOP on
BEGIN;

\echo -n 'ESQ_ENTITY_TYPE: the flags\n'
ALTER TABLE ESQ_ENTITY_TYPE
 DROP COLUMN IF EXISTS ET_ACC_FLG,
 DROP COLUMN IF EXISTS ET_USR_FLG,
 DROP COLUMN IF EXISTS ET_ORG_FLG,
 DROP COLUMN IF EXISTS ET_LINK_FLG,
 DROP COLUMN IF EXISTS ET_TREE_FLGS;

\echo -n 'Updating DB_VERSION -> 2.0.6\n'
UPDATE ESQ_ORG_PAR SET OPR_VALUE = '2.0.6'
 WHERE OPR_ORG_PK = 1 AND OPR_PAR_NAME = 'DB_VERSION' AND OPR_PAR_ET_PK = 0;

COMMIT;

\echo -n 'Done\n'
