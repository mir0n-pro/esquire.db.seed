---------------------------------------
--
---------------------------------------
CREATE OR REPLACE TRIGGER esq_user_group_briud BEFORE INSERT OR DELETE OR UPDATE ON ESQ_USER_GROUP
FOR EACH ROW
DECLARE
    oper VARCHAR2(1) := 'D';
BEGIN
    IF DELETING THEN
        INSERT INTO esq_user_group_log (
          usgl_action
         ,usgl_pk
         ,usgl_et_pk
         ,usgl_name
         ,usgl_org_pk
         ,usgl_desc
         ,usgl_change_no
         ,usgl_crl_id
         ,usgl_req_id
         ,usgl_uid
        ) VALUES (
          oper
         ,:OLD.usg_pk
         ,:OLD.usg_et_pk
         ,:OLD.usg_name
         ,:OLD.usg_org_pk
         ,:OLD.usg_desc
         ,:OLD.usg_change_no + 1
         ,:OLD.usg_crl_id
         ,:OLD.usg_req_id
         ,:OLD.usg_uid
        );
    ELSE
        oper := 'U';
        IF INSERTING THEN
            oper := 'I';
        END IF;

        INSERT INTO esq_user_group_log (
          usgl_action
         ,usgl_pk
         ,usgl_et_pk
         ,usgl_name
         ,usgl_org_pk
         ,usgl_desc
         ,usgl_change_no
         ,usgl_crl_id
         ,usgl_req_id
         ,usgl_uid
        ) VALUES (
          oper
         ,:NEW.usg_pk
         ,:NEW.usg_et_pk
         ,:NEW.usg_name
         ,:NEW.usg_org_pk
         ,:NEW.usg_desc
         ,:NEW.usg_change_no
         ,:NEW.usg_crl_id
         ,:NEW.usg_req_id
         ,:NEW.usg_uid
        );
    END IF;
END;
/
SHOW ERRORS
/
