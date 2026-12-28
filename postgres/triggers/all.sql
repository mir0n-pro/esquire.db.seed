-----------------------------------
-- project:	Esquire
-- version:	2.0
-- Copyright (c) Miron 2000,2001,2025
--
-- file :	triggers/all.sql
-- desc:	Creation of audit log triggers
--
-----------------------------------
-- History:
-- 02/24/2026 mir0n Created
-- 08/11/2026 mir0n v1.2.12 esq_bank_info_briud removed from the include list
-- 12/27/2026 mir0n v2.0.7 esq_user_group_briud added to the include list

-- ESQ_ADDRESS
\i ../triggers/esq_address_briud.sql
-- ESQ_PERSON
\i ../triggers/esq_person_briud.sql
-- ESQ_USR
\i ../triggers/esq_user_briud.sql
-- ESQ_AUTH
\i ../triggers/esq_auth_briud.sql
-- ESQ_ORG
\i ../triggers/esq_org_briud.sql
-- ESQ_ACCOUNT
\i ../triggers/esq_account_briud.sql
\i ../triggers/esq_user_group_briud.sql
-- ESQ_USR_PAR
\i ../triggers/esq_usr_par_briud.sql
-- ESQ_ORG_PAR
\i ../triggers/esq_org_par_briud.sql
