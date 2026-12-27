# Release Report: v2.0.4 → HEAD

**Repo:** `esquire.db.seed/develop2`  
**Top commit:** `7194cce`

---

## Release Notes

### doc/release_notes.txt


**12/26/2026** v2.0.6 the flags of the entity types removed  
&nbsp;- the entity type table keeps the number, the name and the description of a kind; what a kind is and does is  
&nbsp;    defined in the kinds file of the services  
&nbsp;- a Postgres forward migration removes the flags from a database that is already seeded  
&nbsp;- the recorded database version moves to 2.0.6  
&nbsp;- both Oracle and Postgres branches (the forward-migration patch is Postgres-only)  

---

## Code Changes

### oracle/changes.txt


**12/26/2026** v2.0.6 the flags of the entity types removed; DB_VERSION -> 2.0.6  
**create\tables.tab**  
&nbsp;- ESQ_ENTITY_TYPE: ET_ACC_FLG, ET_USR_FLG, ET_ORG_FLG, ET_LINK_FLG and ET_TREE_FLGS removed  
**create\tables.cc**  
&nbsp;- ESQ_ET_ACC_FLG_CC, ESQ_ET_USR_FLG_CC, ESQ_ET_ORG_FLG_CC, ESQ_ET_LINK_FLG_CC removed  
**fill\esq_entity_type.sql**  
&nbsp;- the flags are no longer filled  
**fill\root.sql**  
&nbsp;- DB_VERSION 2.0.4 -> 2.0.6  

### postgres/changes.txt


**12/26/2026** v2.0.6 the flags of the entity types removed; DB_VERSION -> 2.0.6  
**create\tables.tab**  
&nbsp;- ESQ_ENTITY_TYPE: ET_ACC_FLG, ET_USR_FLG, ET_ORG_FLG, ET_LINK_FLG and ET_TREE_FLGS removed  
**create\tables.cc**  
&nbsp;- ESQ_ET_ACC_FLG_CC, ESQ_ET_USR_FLG_CC, ESQ_ET_ORG_FLG_CC, ESQ_ET_LINK_FLG_CC removed  
**fill\esq_entity_type.sql**  
&nbsp;- the flags are no longer filled  
**fill\root.sql**  
&nbsp;- DB_VERSION 2.0.4 -> 2.0.6  
**patch\v2.0.6\forward.sql  (new)**  
&nbsp;- created: the five columns and their check constraints dropped from ESQ_ENTITY_TYPE; DB_VERSION -> 2.0.6  

---

## Commits

```

-- 2026-12-26 | commit: 7194cce | mir0n.the.programmer | v2.0.6 the flags of the entity types removed --
M	README.md
M	doc/release_notes.txt
M	erd/ESQ.2026.ERD.vsdx
M	oracle/changes.txt
M	oracle/create/tables.cc
M	oracle/create/tables.tab
M	oracle/fill/esq_entity_type.sql
M	oracle/fill/root.sql
M	postgres/changes.txt
M	postgres/create/tables.cc
M	postgres/create/tables.tab
M	postgres/fill/esq_entity_type.sql
M	postgres/fill/root.sql
A	postgres/patch/v2.0.6/forward.sql
 14 files changed, 137 insertions(+), 133 deletions(-)
```

