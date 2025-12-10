CREATE OR REPLACE TYPE gift_type AS OBJECT (
    gift_id    NUMBER,
    gift_name  VARCHAR2(100),
    description VARCHAR2(3000),
    price      NUMBER(10,2),
    quantity   NUMBER
);
/