CREATE OR REPLACE PACKAGE CUSTOMER_MANAGER AS
    FUNCTION GET_TOTAL_PURCHASE(customer_id NUMBER)
        RETURN NUMBER;

    PROCEDURE ASSIGN_GIFTS_TO_ALL;
END CUSTOMER_MANAGER;
/

CREATE OR REPLACE PACKAGE BODY CUSTOMER_MANAGER AS

    FUNCTION CHOOSE_GIFT_PACKAGE(p_total_purchase NUMBER)
        RETURN NUMBER
    IS
        v_gift_id GIFT_CATALOG.gift_id%TYPE;
    BEGIN
        SELECT gift_id
        INTO v_gift_id
        FROM GIFT_CATALOG
        WHERE min_purchase <= p_total_purchase
        ORDER BY min_purchase DESC
        FETCH FIRST 1 ROW ONLY;

        RETURN v_gift_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END CHOOSE_GIFT_PACKAGE;

    FUNCTION GET_TOTAL_PURCHASE(customer_id NUMBER)
        RETURN NUMBER
    IS
        v_total_purchase NUMBER;
    BEGIN
        SELECT NVL(SUM(oi.unit_price * oi.quantity), 0)
        INTO v_total_purchase
        FROM ORDERS o
        JOIN ORDER_ITEMS oi ON o.order_id = oi.order_id
        WHERE o.customer_id = customer_id;

        RETURN v_total_purchase;
    END GET_TOTAL_PURCHASE;

    PROCEDURE ASSIGN_GIFTS_TO_ALL
    IS
        v_total   NUMBER;
        v_gift_id NUMBER;
    BEGIN
        FOR c IN (SELECT customer_id, email_address FROM customers) LOOP

            v_total   := GET_TOTAL_PURCHASE(c.customer_id);
            v_gift_id := CHOOSE_GIFT_PACKAGE(v_total);

            IF v_gift_id IS NOT NULL THEN
                INSERT INTO customer_rewards (customer_email, gift_id, reward_date)
                VALUES (c.email_address, v_gift_id, SYSDATE);
            END IF;

        END LOOP;

        COMMIT;
    END ASSIGN_GIFTS_TO_ALL;

END CUSTOMER_MANAGER;
/
