# PL/SQL Collections, Records, and GOTO Demonstration  
**Student:** Byiringiro Olivier 27119  
**Course:** Database Development with PL/SQL (INSY 8311)  
**Instructor:** Eric Maniraguha  
**Date:** 2025-11-08   

---

## 1️⃣ Problem Definition  
Inyange Supermarket in Rwanda tracks monthly sales for its employees across different branches. Management wants to automate employee performance analysis using PL/SQL.  

The system should:  
- Store multiple months of employee sales (Collections)  
- Store employee details efficiently (Records)  
- Skip invalid or missing sales data automatically (GOTO)  

This project demonstrates these PL/SQL features to simplify reporting and improve data accuracy.

---

## 2️⃣ Objectives  
- Create and populate employee, product, and sales tables.  
- Implement PL/SQL procedures using Collections, Records, and GOTO.  
- Show clear outputs with total and average calculations.  

---

## 3️⃣ Implemented Procedures  
1. **calc_sales_varray** – Demonstrates collections (VARRAY).  
![Collections Procedure](screenshots/Collections.png)  
2. **show_employee_record** – Demonstrates records.  
![Record Procedure](screenshots/Records.png)  
3. **handle_missing_sales** – Demonstrates GOTO for skipping bad data.  
![GOTO Procedure](screenshots/GOTO.png)

---

## 5️⃣ Results Summary  
The procedures worked successfully:  
- Calculated sales totals and averages using a VARRAY.  
- Displayed employee data neatly using a Record.  
- Skipped invalid months using GOTO for clean output.

---

--------------------------END OF TASKS-------------------------------