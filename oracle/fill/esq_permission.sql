-----------------------------------
-- project: Esquire
-- version: 2.0
-- Copyright (c) Miron 2000,2026
--
-- file :   fill/esq_permission.sql
-- desc:    Fills esq_permission table
--
-----------------------------------
-- History:
--
-- 01/14/2026 mir0n ESQ_PERMISSION.PRM_ET_PK_USR removed
--                  generalized format of permission id
-- 03/03/2026 mir0n permission type refs updated: 0->980 (Admin), 1->982 (Tools)
-- 11/26/2026 mir0n v2.0.4 permission 110 'Esquire Socket' (type 984, Apps)
-- 12/27/2026 mir0n v2.0.7 permission 60 'User Group' (type 980, Admin)

CREATE OR REPLACE PROCEDURE temp_permission (aID IN NUMBER,
    aType       IN NUMBER,
    aEntityType IN NUMBER,
    aName       IN VARCHAR2,
    aDesc       IN VARCHAR2) IS
BEGIN
    INSERT INTO ESQ_PERMISSION (
        PRM_PK,
        PRM_NAME,
        PRM_DESC,
        PRM_PT_PK,
        PRM_ET_PK
    ) VALUES (
        aID,
        aName,
        aDesc,
        aType,
        aEntityType
    );
    commit;
END;
/
show errors;
DELETE FROM ESQ_PERMISSION;
COMMIT;
BEGIN


--                  aID, aType, aEntityType,  aName,                          aDesc)
  temp_permission (   0,   980,           0,  'System',                       'Admin: System functions');
  temp_permission (  20,   980,          20,  'Orgranization',                'Admin: Organization unit functions');
  temp_permission (  30,   980,          30,  'SysAdmin',                     'SysAdmin: Admin functions');
  temp_permission (  32,   980,          32,  'Admin',                        'Admin: Admin functions');
  temp_permission (  34,   980,          34,  'Client',                       'Admin: Client functions');
  temp_permission (  36,   980,          36,  'Merchant',                     'Admin: Merchant functions');
  temp_permission (  50,   980,          50,  'Client Account',               'Admin: Client Account functions');
  temp_permission (  52,   980,          52,  'Merchant Account',             'Admin: Merchant Account functions');
  temp_permission (  54,   980,          54,  'Paper Client Account',         'Admin: Paper Client Account functions');
  temp_permission (  60,   980,          60,  'User Group',                   'Admin: User Group functions');
  temp_permission ( 100,   982,        NULL,  'Esquire Tree',                 'Runs Esquire tree interface');
  temp_permission ( 110,   984,        NULL,  'Esquire Socket',               'Runs Esquire socket interface');


END;
/
drop procedure temp_permission;
