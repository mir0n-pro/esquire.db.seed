-----------------------------------
-- project: Esquire
-- version: 2.0
-- Copyright (c) Miron 2000,2026
--
-- file :   fill/esq_role.sql
-- desc:    Fills sq_role table
--
-----------------------------------
-- History:
-- 03/03/2026 mir0n role_admin_flg -> role_pt_pk (980: Admin, 982: Tools)
-- 09/06/2026 mir0n v1.2.15 VAS-VAS (role_pk=9) and SAV-SAV (role_pk=10) removed
-- 11/26/2026 mir0n v2.0.4 role BLINKY (role_pk=11, type 984) for user kinds 30, 32, 34, 36, with permission 110
-- 12/27/2026 mir0n v2.0.7 permission 60 for the admin roles: allowed for role_pk 1, 2 and 3, not for 4 and 5

-----------------------------------
\echo -n 'SYSADMIN \n'
\qecho -n 'SYSADMIN \n'
-----------------------------------
DO $$
BEGIN
    INSERT INTO esq_role (role_pk,    role_name, role_pt_pk, role_desc) 
           VALUES       (      1,  'SYSADMIN', 980, 'System administrator role');
           
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk) 
           VALUES           (         1,        30);
    
    -- create, update, delete, security,accounting
    -- System
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         1,         0, 'N,Y,');

    -- Orgranization
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         1,        20, 'Y,Y,Y,');

    -- SysAdmin
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         1,        30, 'Y,Y,Y,Y,');
    -- Admin
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         1,        32, 'Y,Y,Y,Y,');
    -- Client
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         1,        34, 'Y,Y,Y,Y,');
    -- Merchant
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         1,        36, 'Y,Y,Y,Y,');

    -- Client Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         1,        50, 'Y,Y,Y,N,Y,');
    -- Merchant Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         1,        52, 'Y,Y,Y,N,Y,');
    -- Paper Clinet Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         1,        54, 'Y,Y,Y,N,Y,');
    -- User Group: create, maintain, delete
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         1,        60, 'Y,Y,Y,');
    COMMIT;
END $$;

-----------------------------------
\echo -n 'SUPERVIZOR \n'
\qecho -n 'SUPERVIZOR \n'
-----------------------------------
DO $$
BEGIN
    INSERT INTO esq_role (role_pk,    role_name, role_pt_pk, role_desc) 
           VALUES       (      2,  'SUPERVIZOR', 980, 'Supervizor role');
           
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk) 
           VALUES           (         2,        32);
    
    -- create, update, delete, security,accounting
    -- Orgranization
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         2,        20, 'Y,Y,Y,');

    -- Admin
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         2,        32, 'Y,Y,Y,Y,');
    -- Client
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         2,        34, 'Y,Y,Y,Y,');
    -- Merchant
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         2,        36, 'Y,Y,Y,Y,');

    -- Client Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         2,        50, 'Y,Y,Y,N,Y,');
    -- Merchant Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         2,        52, 'Y,Y,Y,N,Y,');
    -- Paper Clinet Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         2,        54, 'Y,Y,Y,N,Y,');
    -- User Group: create, maintain, delete
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         2,        60, 'Y,Y,Y,');
    COMMIT;
END $$;

-----------------------------------
\echo -n 'MANAGER\n'
\qecho -n 'MANAGER\n'
-----------------------------------
DO $$
BEGIN
    INSERT INTO esq_role (role_pk,    role_name, role_pt_pk, role_desc) 
           VALUES        (      3,    'MANAGER', 980, 'Office manager role');
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk) 
           VALUES           (         3,        32);
    -- create, update, delete, security,accounting
    -- Orgranization
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         3,        20, 'Y,Y,Y,');
    -- Admin
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         3,        32, 'Y,Y,Y,Y,');
    -- Client
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         3,        34, 'Y,Y,Y,Y,');
    -- Merchant
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         3,        36, 'Y,Y,Y,Y,');
    -- Client Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         3,        50, 'Y,Y,Y,N,Y,');
    -- Merchant Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         3,        52, 'Y,Y,Y,N,Y,');
    -- Paper Clinet Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         3,        54, 'Y,Y,Y,N,Y,');
    -- User Group: create, maintain, delete
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         3,        60, 'Y,Y,Y,');
    COMMIT;
END $$;

-----------------------------------
\echo -n 'OPERATOR\n'
\qecho -n 'OPERATOR\n'
-----------------------------------
DO $$
BEGIN
    INSERT INTO esq_role (role_pk,    role_name, role_pt_pk, role_desc) 
           VALUES        (      4,    'OPERATOR', 980, 'Office operator role');
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk) 
           VALUES           (         4,        32);
    -- create, update, delete, security,accounting
    -- Orgranization
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         4,        20, 'N,N,N,');
    -- Admin
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         4,        32, 'N,N,N,N,');
    -- Client
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         4,        34, 'N,Y,N,N,');
    -- Merchant
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         4,        36, 'N,Y,N,N,');
    -- Client Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         4,        50, 'N,Y,N,N,Y,');
    -- Merchant Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         4,        52, 'N,Y,N,N,Y,');
    -- Paper Clinet Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         4,        54, 'Y,Y,Y,N,Y,');
    -- User Group: create, maintain, delete
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         4,        60, 'N,N,N,');
    COMMIT;
END $$;

-----------------------------------
\echo -n 'SUPPORT\n'
\qecho -n 'SUPPORT\n'
-----------------------------------
DO $$
BEGIN
    INSERT INTO esq_role (role_pk,    role_name, role_pt_pk, role_desc) 
           VALUES       (      5,     'SUPPORT',  980, 'Customer support role');
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk) 
           VALUES           (         5,        32);
    -- create, update, delete, security,accounting
    -- Orgranization
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         5,        20, 'N,N,N,');
    -- Admin
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         5,        30, 'N,N,N,N,');
    -- Client
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         5,        32, 'N,Y,N,Y,');
    -- Merchant
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         5,        34, 'N,Y,N,Y,');
    -- Client Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         5,        50, 'N,Y,N,N,N,');
    -- Merchant Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         5,        52, 'N,Y,N,N,N,');
    -- Paper Clinet Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         5,        54, 'Y,Y,Y,N,Y,');
    -- User Group: create, maintain, delete
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         5,        60, 'N,N,N,');
    COMMIT;
END $$;

-----------------------------------
\echo -n 'CLIENT\n'
\qecho -n 'CLIENT\n'
-----------------------------------
DO $$
BEGIN
    INSERT INTO esq_role (role_pk,    role_name, role_pt_pk, role_desc) 
           VALUES       (      6,     'CLIENT', 980, 'Client role');
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk) 
           VALUES           (         6,        34);
    -- Paper Clinet Account
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES           (         6,        54, 'N,N,N,N,Y,');
    COMMIT;
END $$;

-----------------------------------
\echo -n 'MERCHANT\n'
\qecho -n 'MERCHANT\n'
-----------------------------------
DO $$
BEGIN
    INSERT INTO esq_role (role_pk,    role_name, role_pt_pk, role_desc) 
           VALUES       (      7,     'MERCHANT', 980, 'Merchant role');
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk) 
           VALUES           (         7,        36);
    -- Paper Account
    -- INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
    --       VALUES           (         7,        54, 'N,N,N,N,N,');
    COMMIT;
END $$;

-----------------------------------
\echo -n 'TREE\n'
\qecho -n 'TREE\n'
-----------------------------------
DO $$
BEGIN
    INSERT INTO esq_role (role_pk,    role_name, role_pt_pk, role_desc) 
           VALUES       (      8,        'TREE', 982, 'Use of Esquire explorer api');
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk) 
           VALUES           (         8,        30);
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk) 
           VALUES           (         8,        32);
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk) 
           VALUES           (         8,        34);
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk) 
           VALUES           (         8,        36);
    -- Esqurie API
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs) 
           VALUES            (         8,       100, 'Y,');
    COMMIT;

END $$;

-----------------------------------
\echo -n 'BLINKY\n'
\qecho -n 'BLINKY\n'
-----------------------------------
DO $$
BEGIN
    INSERT INTO esq_role (role_pk,    role_name, role_pt_pk, role_desc)
           VALUES       (     11,      'BLINKY', 984, 'Use of Esquire socket interface');
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk)
           VALUES           (        11,        30);
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk)
           VALUES           (        11,        32);
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk)
           VALUES           (        11,        34);
    INSERT INTO esq_role_et (rt_role_pk,  rt_et_pk)
           VALUES           (        11,        36);
    -- Esquire socket
    INSERT INTO esq_role_prm (rp_role_pk, rp_prm_pk, rp_allowed_flgs)
           VALUES            (        11,       110, 'Y,');
    COMMIT;

END $$;

