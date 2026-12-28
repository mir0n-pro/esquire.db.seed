-----------------------------------
-- project: Esquire
-- version: 2.0
-- Copyright (c) Miron 2000,2025
--
-- file : fill/esq_entity_type.sql
-- desc:  Fills esq_entity_type table
--
-----------------------------------
-- History:
-- 12/27/2026 mir0n v2.0.7 kinds 60 and 61, the user group and its shortcut
--  

CREATE OR REPLACE PROCEDURE temp_entity_type (
    aID IN 			integer,
    aName       varchar,
    aDesc       varchar
) LANGUAGE plpgsql
AS $$
BEGIN
  INSERT INTO esq_entity_type (
    et_pk,
    et_name,
    et_desc
  ) VALUES (
    aID,          -- ET_PK,
    aName,        -- ET_NAME,
    aDesc         -- ET_DESC
  );
END $$;

DO $$
BEGIN
	DELETE FROM esq_entity_type;
--                  aID,             aName, aDesc)
  CALL temp_entity_type (  0,               'System',  'System root');
  CALL temp_entity_type (  2,          'Sys admin-s',  'Admin-s folder');
  CALL temp_entity_type (  4,          'All admin-s',  'Admin-s folder');
  CALL temp_entity_type (  6,         'All accounts',  'Accounts folder');
  CALL temp_entity_type (  8,          'All clients',  'Clients folder');
  CALL temp_entity_type ( 10,        'All merchants',  'Merchants folder');

  CALL temp_entity_type ( 20,         'Organization',  'Organization unit');
  CALL temp_entity_type ( 21,         'Organization',  'Shortcut to Organization unit');

  CALL temp_entity_type ( 30,             'SysAdmin',  'System Administrator profile');
  CALL temp_entity_type ( 31,             'SysAdmin',  'Shortcut to System Administrator profile');
  CALL temp_entity_type ( 32,                'Admin',  'Administrator profile');
  CALL temp_entity_type ( 33,                'Admin',  'Shortcut to Administrator profile');
  CALL temp_entity_type ( 34,               'Client',  'Client profile');
  CALL temp_entity_type ( 35,               'Client',  'Shortcut to client profile');
  CALL temp_entity_type ( 36,             'Merchant',  'Merchant profile');
  CALL temp_entity_type ( 37,             'Merchant',  'Shortcut to merchant profile');

  CALL temp_entity_type ( 50,       'Client Account',  'Client Account');
  CALL temp_entity_type ( 51,       'Client Account',  'Shortcut to client account');
  CALL temp_entity_type ( 52,     'Merchant Account',  'Merchant Account');
  CALL temp_entity_type ( 53,     'Merchant Account',  'Shortcut to merchant account');
  CALL temp_entity_type ( 54, 'Paper Client Account',  'Paper Client Account');
  CALL temp_entity_type ( 55, 'Paper Client Account',  'Shortcut to Paper Client Account');

  CALL temp_entity_type ( 60,           'User Group',  'User group');
  CALL temp_entity_type ( 61,           'User Group',  'Shortcut to user group');

  COMMIT;
END $$;

DROP PROCEDURE temp_entity_type;

\echo -n 'Done\n'
\qecho -n 'Done\n'
