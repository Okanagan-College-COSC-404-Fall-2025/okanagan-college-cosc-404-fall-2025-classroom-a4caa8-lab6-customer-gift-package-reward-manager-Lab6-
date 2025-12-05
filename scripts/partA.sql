CREATE OR REPLACE TYPE gift_item_tab AS TABLE OF VARCHAR2(100);
/

CREATE TABLE GIFT_CATALOG (
    gift_id NUMBER PRIMARY KEY,
    min_purchase NUMBER NOT NULL,
    gifts gift_item_tab
)

NESTED TABLE gifts STORE AS gifts_items_nt;

INSERT INTO GIFT_CATALOG VALUES(
    1, 
    100, 
    gift_item_tab('Mug', 'T-Shirt', 'Keychain')
);

INSERT INTO GIFT_CATALOG VALUES(
    2, 
    1000, 
    gift_item_tab('Backpack', 'Headphones')
);

INSERT INTO GIFT_CATALOG VALUES(
    3, 
    10000, 
    gift_item_tab('Smartwatch', 'Bluetooth Speaker', 'Fitness Tracker')
);

COMMIT;
