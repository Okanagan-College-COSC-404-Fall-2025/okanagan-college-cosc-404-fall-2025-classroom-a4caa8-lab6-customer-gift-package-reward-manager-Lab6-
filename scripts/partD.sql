SET SERVEROUTPUT ON;

BEGIN
    CUSTOMER_MANAGER.ASSIGN_GIFTS_TO_ALL;
END;
/

CREATE OR REPLACE PROCEDURE FIRST_FIVE_CUSTOMERS
IS
    v_count NUMBER := 0;
BEGIN
    FOR r IN (
        SELECT cr.customer_email,
               gc.gifts,
               gc.min_purchase,
               gc.gift_id
               FROM CUSTOMER_REWARDS cr
               JOIN GIFT_CATALOG gc ON cr.gift_id = gc.gift_id
               ORDER BY cr.reward_date
    ) LOOP

    v_count := v_count + 1;
    EXIT WHEN v_count > 5;

    DBMS_OUTPUT.PUT_LINE('Customer Email: ' || r.customer_email);
    DBMS_OUTPUT.PUT_LINE('Gift ID: ' || r.gift_id);
    DBMS_OUTPUT.PUT_LINE('Minimum Purchase Required: ' || r.min_purchase);
    DBMS_OUTPUT.PUT_LINE('Gifts: ');

    FOR i IN 1 .. r.gifts.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE('  - ' || r.gifts(i));
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('-----------------------------');
    END LOOP;
END;
/

BEGIN
    FIRST_FIVE_CUSTOMERS;
END;
/