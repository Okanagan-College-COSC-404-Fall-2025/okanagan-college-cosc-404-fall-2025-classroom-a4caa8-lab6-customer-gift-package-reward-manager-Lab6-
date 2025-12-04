CREATE TABLE gifts_catalogue (
    GIFT_ID NUMBER PRIMARY KEY,
    MIN_PURCHASE NUMBER NOT NULL,
    items gift_type_list
)
NESTED TABLE items STORE AS gift_items_nt;
/