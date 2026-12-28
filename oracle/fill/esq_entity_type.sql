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

CREATE OR REPLACE PROCEDURE temp_entity_type (aID IN NUMBER,
    aName       IN VARCHAR2,
    aDesc       IN VARCHAR2) IS
BEGIN

  INSERT INTO ESQ_ENTITY_TYPE (
    ET_PK,
    ET_NAME,
    ET_DESC
  ) VALUES (
    aID,          -- ET_PK,
    aName,        -- ET_NAME,
    aDesc         -- ET_DESC
  );
  commit;
END;                                                    
/
show errors;                      
DELETE FROM ESQ_ENTITY_TYPE;
COMMIT;
BEGIN

--                  aID,             aName, aDesc)
  temp_entity_type (  0,               'System',  'System root');
  temp_entity_type (  2,          'Sys admin-s',  'Admin-s folder');
  temp_entity_type (  4,          'All admin-s',  'Admin-s folder');
  temp_entity_type (  6,         'All accounts',  'Accounts folder');
  temp_entity_type (  8,          'All clients',  'Clients folder');
  temp_entity_type ( 10,        'All merchants',  'Merchants folder');

  temp_entity_type ( 20,         'Organization',  'Organization unit');
  temp_entity_type ( 21,         'Organization',  'Shortcut to Organization unit');

  temp_entity_type ( 30,             'SysAdmin',  'System Administrator profile');
  temp_entity_type ( 31,             'SysAdmin',  'Shortcut to System Administrator profile');
  temp_entity_type ( 32,                'Admin',  'Administrator profile');
  temp_entity_type ( 33,                'Admin',  'Shortcut to Administrator profile');
  temp_entity_type ( 34,               'Client',  'Client profile');
  temp_entity_type ( 35,               'Client',  'Shortcut to client profile');
  temp_entity_type ( 36,             'Merchant',  'Merchant profile');
  temp_entity_type ( 37,             'Merchant',  'Shortcut to merchant profile');

  temp_entity_type ( 50,       'Client Account',  'Client Account');
  temp_entity_type ( 51,       'Client Account',  'Shortcut to client account');
  temp_entity_type ( 52,     'Merchant Account',  'Merchant Account');
  temp_entity_type ( 53,     'Merchant Account',  'Shortcut to merchant account');
  temp_entity_type ( 54, 'Paper Client Account',  'Paper Client Account');
  temp_entity_type ( 55, 'Paper Client Account',  'Shortcut to Paper Client Account');

  temp_entity_type ( 60,           'User Group',  'User group');
  temp_entity_type ( 61,           'User Group',  'Shortcut to user group');

END;
/
drop procedure temp_entity_type;
