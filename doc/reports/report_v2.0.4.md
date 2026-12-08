# Release Report: v2.0.3 → HEAD

**Repo:** `esquire.db.seed/develop2`  
**Top commit:** `afd51e0`

---

## Release Notes

### doc/release_notes.txt


**11/27/2026** v2.0.4 the BLINKY role  
&nbsp;- a new permission to run the Esquire socket interface, and a new app role, BLINKY, that grants it  
&nbsp;- the main admin and the Test Driver get BLINKY  
&nbsp;- a Postgres forward migration adds them to a database that is already seeded  
&nbsp;- the recorded database version moves to 2.0.4  
&nbsp;- both Oracle and Postgres branches (the forward-migration patch is Postgres-only)  

---

## Code Changes

### oracle/changes.txt


**11/27/2026** v2.0.4 the BLINKY role; DB_VERSION -> 2.0.4  
**fill\esq_permission.sql**  
&nbsp;- permission 110 'Esquire Socket' (type 984, Apps)  
**fill\esq_role.sql**  
&nbsp;- role BLINKY (role_pk=11, type 984) for user kinds 30, 32, 34, 36, with permission 110  
**fill\initial-entities.sql**  
&nbsp;- BLINKY (role_pk=11) for mainadmin (usr_pk=5) and the Test Driver (usr_pk=15)  
**fill\root.sql**  
&nbsp;- DB_VERSION 2.0.3 -> 2.0.4  

### postgres/changes.txt


**11/27/2026** v2.0.4 the BLINKY role; DB_VERSION -> 2.0.4  
**fill\esq_permission.sql**  
&nbsp;- permission 110 'Esquire Socket' (type 984, Apps)  
**fill\esq_role.sql**  
&nbsp;- role BLINKY (role_pk=11, type 984) for user kinds 30, 32, 34, 36, with permission 110  
**fill\initial-entities.sql**  
&nbsp;- BLINKY (role_pk=11) for mainadmin (usr_pk=5) and the Test Driver (usr_pk=15)  
**fill\root.sql**  
&nbsp;- DB_VERSION 2.0.3 -> 2.0.4  
**patch\v2.0.4\forward.sql  (new)**  
&nbsp;- created: permission 110 and role BLINKY (role_pk=11, type 984); BLINKY for usr_pk 5 and 15; DB_VERSION 2.0.3 -> 2.0.4  

---

## Commits

```

-- 2026-12-08 | commit: afd51e0 | mir0n.the.programmer | v2.0.4 - finalization --
M	README.md
 1 file changed, 4 insertions(+), 5 deletions(-)

-- 2026-11-27 | commit: 8f20d8c | mir0n.the.programmer | v2.0.4 the BLINKY role --
M	doc/release_notes.txt
M	oracle/changes.txt
M	oracle/fill/esq_permission.sql
M	oracle/fill/esq_role.sql
M	oracle/fill/initial-entities.sql
M	oracle/fill/root.sql
M	postgres/changes.txt
A	postgres/create/create.lst
A	postgres/create/esq2025-create.log
M	postgres/fill/esq_permission.sql
M	postgres/fill/esq_role.sql
M	postgres/fill/initial-entities.sql
M	postgres/fill/root.sql
A	postgres/patch/v2.0.4/forward.sql
 14 files changed, 175 insertions(+), 2 deletions(-)
```

---

## Files Modified

```
M	README.md
M	doc/release_notes.txt
M	oracle/changes.txt
M	oracle/fill/esq_permission.sql
M	oracle/fill/esq_role.sql
M	oracle/fill/initial-entities.sql
M	oracle/fill/root.sql
M	postgres/changes.txt
A	postgres/create/create.lst
A	postgres/create/esq2025-create.log
M	postgres/fill/esq_permission.sql
M	postgres/fill/esq_role.sql
M	postgres/fill/initial-entities.sql
M	postgres/fill/root.sql
A	postgres/patch/v2.0.4/forward.sql
 15 files changed, 179 insertions(+), 7 deletions(-)
```

---

*From `v2.0.3` till `HEAD`*
