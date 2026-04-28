--------------------------------------------------------
--  File created - Monday-December-15-2025   
--------------------------------------------------------
--------------------------------------------------------
--  DDL for Sequence SEQ_STATS
--------------------------------------------------------

   CREATE SEQUENCE  "IEE2019062"."SEQ_STATS"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOCYCLE   ;
--------------------------------------------------------
--  DDL for Sequence SEQ_ORDER
--------------------------------------------------------

   CREATE SEQUENCE  "IEE2019062"."SEQ_ORDER"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 120 CACHE 20 NOORDER  NOCYCLE   ;
--------------------------------------------------------
--  DDL for Sequence SEQ_MENU
--------------------------------------------------------

   CREATE SEQUENCE  "IEE2019062"."SEQ_MENU"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 21 CACHE 20 NOORDER  NOCYCLE   ;
--------------------------------------------------------
--  DDL for Sequence SEQ_LOG
--------------------------------------------------------

   CREATE SEQUENCE  "IEE2019062"."SEQ_LOG"  MINVALUE 1 MAXVALUE 9999999999999999999999999999 INCREMENT BY 1 START WITH 1 CACHE 20 NOORDER  NOCYCLE   ;
--------------------------------------------------------
--  DDL for Table APP_LOG
--------------------------------------------------------

  CREATE TABLE "IEE2019062"."APP_LOG" 
   (	"LOG_ID" NUMBER, 
	"LOG_DATE" TIMESTAMP (6) DEFAULT SYSTIMESTAMP, 
	"LOG_LEVEL" VARCHAR2(20 BYTE), 
	"SOURCE" VARCHAR2(50 BYTE), 
	"MESSAGE" VARCHAR2(4000 BYTE)
   ) SEGMENT CREATION DEFERRED 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table MENU_ITEMS
--------------------------------------------------------

  CREATE TABLE "IEE2019062"."MENU_ITEMS" 
   (	"ITEM_ID" NUMBER, 
	"NAME" VARCHAR2(100 BYTE), 
	"PRICE" NUMBER(10,2), 
	"CATEGORY" VARCHAR2(50 BYTE)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table ORDERS
--------------------------------------------------------

  CREATE TABLE "IEE2019062"."ORDERS" 
   (	"ORDER_ID" NUMBER, 
	"ORDER_DATE" TIMESTAMP (6) DEFAULT SYSTIMESTAMP, 
	"STATUS" VARCHAR2(50 BYTE), 
	"TOTAL_AMOUNT" NUMBER(10,2)
   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table ORDER_DETAILS
--------------------------------------------------------

  CREATE TABLE "IEE2019062"."ORDER_DETAILS" 
   (	"DETAIL_ID" NUMBER, 
	"ORDER_ID" NUMBER, 
	"ITEM_ID" NUMBER, 
	"QUANTITY" NUMBER, 
	"SUBTOTAL" NUMBER(10,2), 
	"ITEM_STATUS" VARCHAR2(20 BYTE) DEFAULT 'PENDING' -- PENDING, DONE

   ) SEGMENT CREATION IMMEDIATE 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Table PRODUCT_STATS
--------------------------------------------------------

  CREATE TABLE "IEE2019062"."PRODUCT_STATS" 
   (	"STAT_ID" NUMBER, 
	"ITEM_NAME" VARCHAR2(100 BYTE), 
	"TOTAL_SOLD" NUMBER DEFAULT 0, 
	"LAST_SOLD_DATE" TIMESTAMP (6) DEFAULT SYSTIMESTAMP
   ) SEGMENT CREATION DEFERRED 
  PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  TABLESPACE "USERS" ;
REM INSERTING into IEE2019062.APP_LOG
SET DEFINE OFF;
REM INSERTING into IEE2019062.MENU_ITEMS
SET DEFINE OFF;
Insert into IEE2019062.MENU_ITEMS (ITEM_ID,NAME,PRICE,CATEGORY) values (1,'Cheeseburger',3.5,'Burger');
Insert into IEE2019062.MENU_ITEMS (ITEM_ID,NAME,PRICE,CATEGORY) values (2,'Chicken Burger',4.5,'Burger');
Insert into IEE2019062.MENU_ITEMS (ITEM_ID,NAME,PRICE,CATEGORY) values (3,'Bacon Burger',5,'Burger');
Insert into IEE2019062.MENU_ITEMS (ITEM_ID,NAME,PRICE,CATEGORY) values (4,'Coca Cola',1.5,'Drink');
Insert into IEE2019062.MENU_ITEMS (ITEM_ID,NAME,PRICE,CATEGORY) values (5,'Water',0.5,'Drink');
Insert into IEE2019062.MENU_ITEMS (ITEM_ID,NAME,PRICE,CATEGORY) values (6,'Fanta',1.5,'Drink');
Insert into IEE2019062.MENU_ITEMS (ITEM_ID,NAME,PRICE,CATEGORY) values (7,'Ice Cream',2.5,'Sweet');
Insert into IEE2019062.MENU_ITEMS (ITEM_ID,NAME,PRICE,CATEGORY) values (8,'Donut',1.2,'Sweet');
Insert into IEE2019062.MENU_ITEMS (ITEM_ID,NAME,PRICE,CATEGORY) values (9,'Chocolate Cake',3,'Sweet');
REM INSERTING into IEE2019062.ORDERS
SET DEFINE OFF;
Insert into IEE2019062.ORDERS (ORDER_ID,ORDER_DATE,STATUS,TOTAL_AMOUNT) values (100,to_timestamp('15-DEC-25 02.31.35.020063000 AM','DD-MON-RR HH.MI.SSXFF AM'),'READY_FOR_PICKUP',5);
REM INSERTING into IEE2019062.ORDER_DETAILS
SET DEFINE OFF;
Insert into IEE2019062.ORDER_DETAILS (DETAIL_ID,ORDER_ID,ITEM_ID,QUANTITY,SUBTOTAL,ITEM_STATUS) values (101,100,3,1,5,'DONE');
REM INSERTING into IEE2019062.PRODUCT_STATS
SET DEFINE OFF;
--------------------------------------------------------
--  DDL for Index SYS_C00130898
--------------------------------------------------------

  CREATE UNIQUE INDEX "IEE2019062"."SYS_C00130898" ON "IEE2019062"."RESTAURANT_TABLES" ("ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C00130899
--------------------------------------------------------

  CREATE UNIQUE INDEX "IEE2019062"."SYS_C00130899" ON "IEE2019062"."RESTAURANT_TABLES" ("TABLE_NUMBER") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C00133876
--------------------------------------------------------

  CREATE UNIQUE INDEX "IEE2019062"."SYS_C00133876" ON "IEE2019062"."MENU_ITEMS" ("ITEM_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C00133877
--------------------------------------------------------

  CREATE UNIQUE INDEX "IEE2019062"."SYS_C00133877" ON "IEE2019062"."ORDERS" ("ORDER_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C00133878
--------------------------------------------------------

  CREATE UNIQUE INDEX "IEE2019062"."SYS_C00133878" ON "IEE2019062"."ORDER_DETAILS" ("DETAIL_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C00133881
--------------------------------------------------------

  CREATE UNIQUE INDEX "IEE2019062"."SYS_C00133881" ON "IEE2019062"."APP_LOG" ("LOG_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C00133882
--------------------------------------------------------

  CREATE UNIQUE INDEX "IEE2019062"."SYS_C00133882" ON "IEE2019062"."PRODUCT_STATS" ("STAT_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C00133881
--------------------------------------------------------

  CREATE UNIQUE INDEX "IEE2019062"."SYS_C00133881" ON "IEE2019062"."APP_LOG" ("LOG_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C00133876
--------------------------------------------------------

  CREATE UNIQUE INDEX "IEE2019062"."SYS_C00133876" ON "IEE2019062"."MENU_ITEMS" ("ITEM_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C00133877
--------------------------------------------------------

  CREATE UNIQUE INDEX "IEE2019062"."SYS_C00133877" ON "IEE2019062"."ORDERS" ("ORDER_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C00133878
--------------------------------------------------------

  CREATE UNIQUE INDEX "IEE2019062"."SYS_C00133878" ON "IEE2019062"."ORDER_DETAILS" ("DETAIL_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Index SYS_C00133882
--------------------------------------------------------

  CREATE UNIQUE INDEX "IEE2019062"."SYS_C00133882" ON "IEE2019062"."PRODUCT_STATS" ("STAT_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 
  TABLESPACE "USERS" ;
--------------------------------------------------------
--  DDL for Trigger TRG_UPDATE_SALES_STATS
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "IEE2019062"."TRG_UPDATE_SALES_STATS" 
AFTER INSERT ON ORDER_DETAILS
FOR EACH ROW
DECLARE
    v_item_name VARCHAR2(100);
    v_count NUMBER;
BEGIN
    
    SELECT name INTO v_item_name 
    FROM MENU_ITEMS 
    WHERE item_id = :NEW.item_id;

    
    SELECT count(*) INTO v_count 
    FROM PRODUCT_STATS 
    WHERE item_name = v_item_name;

    IF v_count > 0 THEN
        
        UPDATE PRODUCT_STATS
        SET total_sold = total_sold + :NEW.quantity,
            last_sold_date = SYSTIMESTAMP
        WHERE item_name = v_item_name;
    ELSE
        
        INSERT INTO PRODUCT_STATS (stat_id, item_name, total_sold, last_sold_date)
        VALUES (seq_stats.NEXTVAL, v_item_name, :NEW.quantity, SYSTIMESTAMP);
    END IF;
END;

/
ALTER TRIGGER "IEE2019062"."TRG_UPDATE_SALES_STATS" ENABLE;
--------------------------------------------------------
--  DDL for Trigger TRG_UPDATE_SALES_STATS
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "IEE2019062"."TRG_UPDATE_SALES_STATS" 
AFTER INSERT ON ORDER_DETAILS
FOR EACH ROW
DECLARE
    v_item_name VARCHAR2(100);
    v_count NUMBER;
BEGIN
   
    SELECT name INTO v_item_name 
    FROM MENU_ITEMS 
    WHERE item_id = :NEW.item_id;


    SELECT count(*) INTO v_count 
    FROM PRODUCT_STATS 
    WHERE item_name = v_item_name;

    IF v_count > 0 THEN
      
        UPDATE PRODUCT_STATS
        SET total_sold = total_sold + :NEW.quantity,
            last_sold_date = SYSTIMESTAMP
        WHERE item_name = v_item_name;
    ELSE
      
        INSERT INTO PRODUCT_STATS (stat_id, item_name, total_sold, last_sold_date)
        VALUES (seq_stats.NEXTVAL, v_item_name, :NEW.quantity, SYSTIMESTAMP);
    END IF;
END;

/
ALTER TRIGGER "IEE2019062"."TRG_UPDATE_SALES_STATS" ENABLE;
--------------------------------------------------------
--  DDL for Procedure ADD_LOG
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "IEE2019062"."ADD_LOG" (
    p_level IN VARCHAR2,
    p_source IN VARCHAR2,
    p_message IN VARCHAR2
) AS
BEGIN
    INSERT INTO APP_LOG (log_id, log_level, source, message)
    VALUES (seq_log.NEXTVAL, p_level, p_source, p_message);

    COMMIT;
END;

/
--------------------------------------------------------
--  DDL for Procedure ADD_ORDER_DETAIL
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "IEE2019062"."ADD_ORDER_DETAIL" (
    p_order_id IN NUMBER,
    p_item_id IN NUMBER,
    p_qty IN NUMBER,
    p_subtotal IN NUMBER
) AS
BEGIN
    INSERT INTO ORDER_DETAILS (detail_id, order_id, item_id, quantity, subtotal, item_status)
    VALUES (seq_order.NEXTVAL, p_order_id, p_item_id, p_qty, p_subtotal, 'PENDING');
    COMMIT;
END;

/
--------------------------------------------------------
--  DDL for Procedure COMPLETE_PICKUP
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "IEE2019062"."COMPLETE_PICKUP" (p_order_id IN NUMBER) AS
BEGIN
    UPDATE ORDERS SET status = 'DELIVERED' WHERE order_id = p_order_id;
    COMMIT;
END;

/
--------------------------------------------------------
--  DDL for Procedure CREATE_ORDER_HEADER
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "IEE2019062"."CREATE_ORDER_HEADER" (
    p_total IN NUMBER,
    p_new_id OUT NUMBER
) AS
BEGIN
    INSERT INTO ORDERS (order_id, status, total_amount)
    VALUES (seq_order.NEXTVAL, 'COMPLETED', p_total) -- COMPLETED = Πληρώθηκε
    RETURNING order_id INTO p_new_id;
    COMMIT;
END;

/
--------------------------------------------------------
--  DDL for Procedure GET_BAR_ITEMS
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "IEE2019062"."GET_BAR_ITEMS" (p_cursor OUT SYS_REFCURSOR) AS
BEGIN
    OPEN p_cursor FOR
        SELECT d.detail_id, d.order_id, m.name, d.quantity 
        FROM ORDER_DETAILS d
        JOIN MENU_ITEMS m ON d.item_id = m.item_id
        WHERE (UPPER(m.category) LIKE '%DRINK%' 
            OR UPPER(m.category) LIKE '%SWEET%' 
            OR UPPER(m.category) LIKE '%SIDE%')
          AND d.item_status = 'PENDING'
        ORDER BY d.order_id ASC;
END;

/
--------------------------------------------------------
--  DDL for Procedure GET_ITEMS_BY_CATEGORY
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "IEE2019062"."GET_ITEMS_BY_CATEGORY" (
    p_category IN VARCHAR2,
    p_cursor OUT SYS_REFCURSOR
) AS
BEGIN
    OPEN p_cursor FOR
        SELECT item_id, name, price 
        FROM MENU_ITEMS 
    
        WHERE UPPER(category) LIKE '%' || UPPER(p_category) || '%'
        ORDER BY name;
END;

/
--------------------------------------------------------
--  DDL for Procedure GET_KITCHEN_ITEMS
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "IEE2019062"."GET_KITCHEN_ITEMS" (p_cursor OUT SYS_REFCURSOR) AS
BEGIN
    OPEN p_cursor FOR
        SELECT d.detail_id, d.order_id, m.name, d.quantity 
        FROM ORDER_DETAILS d
        JOIN MENU_ITEMS m ON d.item_id = m.item_id
        WHERE UPPER(m.category) LIKE '%BURGER%'
          AND d.item_status = 'PENDING'
        ORDER BY d.order_id ASC;
END;

/
--------------------------------------------------------
--  DDL for Procedure GET_PICKUP_ORDERS
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "IEE2019062"."GET_PICKUP_ORDERS" (p_cursor OUT SYS_REFCURSOR) AS
BEGIN
    OPEN p_cursor FOR
        SELECT order_id, to_char(order_date, 'HH24:MI') as order_time 
        FROM ORDERS 
        WHERE status = 'READY_FOR_PICKUP'
        ORDER BY order_id ASC;
END;

/
--------------------------------------------------------
--  DDL for Procedure MARK_ITEM_DONE
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "IEE2019062"."MARK_ITEM_DONE" (p_detail_id IN NUMBER) AS
    v_order_id NUMBER;
    v_pending_count NUMBER;
BEGIN
    SELECT order_id INTO v_order_id FROM ORDER_DETAILS WHERE detail_id = p_detail_id;
    UPDATE ORDER_DETAILS SET item_status = 'DONE' WHERE detail_id = p_detail_id;


    SELECT count(*) INTO v_pending_count 
    FROM ORDER_DETAILS 
    WHERE order_id = v_order_id AND item_status = 'PENDING';

    
    IF v_pending_count = 0 THEN
        UPDATE ORDERS SET status = 'READY_FOR_PICKUP' WHERE order_id = v_order_id;
    END IF;

    COMMIT;
END;

/
--------------------------------------------------------
--  Constraints for Table APP_LOG
--------------------------------------------------------

  ALTER TABLE "IEE2019062"."APP_LOG" ADD PRIMARY KEY ("LOG_ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table MENU_ITEMS
--------------------------------------------------------

  ALTER TABLE "IEE2019062"."MENU_ITEMS" ADD PRIMARY KEY ("ITEM_ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table ORDERS
--------------------------------------------------------

  ALTER TABLE "IEE2019062"."ORDERS" ADD PRIMARY KEY ("ORDER_ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table ORDER_DETAILS
--------------------------------------------------------

  ALTER TABLE "IEE2019062"."ORDER_DETAILS" ADD PRIMARY KEY ("DETAIL_ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Constraints for Table PRODUCT_STATS
--------------------------------------------------------

  ALTER TABLE "IEE2019062"."PRODUCT_STATS" ADD PRIMARY KEY ("STAT_ID")
  USING INDEX PCTFREE 10 INITRANS 2 MAXTRANS 255 
  TABLESPACE "USERS"  ENABLE;
--------------------------------------------------------
--  Ref Constraints for Table ORDER_DETAILS
--------------------------------------------------------

  ALTER TABLE "IEE2019062"."ORDER_DETAILS" ADD FOREIGN KEY ("ORDER_ID")
	  REFERENCES "IEE2019062"."ORDERS" ("ORDER_ID") ENABLE;
  ALTER TABLE "IEE2019062"."ORDER_DETAILS" ADD FOREIGN KEY ("ITEM_ID")
	  REFERENCES "IEE2019062"."MENU_ITEMS" ("ITEM_ID") ENABLE;
