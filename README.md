
---

## 🧠 Problem Overview

The assignment focuses on solving analytical problems across three domains:

- **SQL** → Business data analysis (Hotel & Clinic systems)
- **Excel** → Ticket lifecycle and time-based analysis
- **Python** → Logical problem-solving

---

 🗄️ SQL Analysis

 Hotel System
- Retrieved last booked room per user
- Calculated total billing for bookings
- Filtered high-value bills (>1000)
- Identified most & least ordered items per month
- Found second highest bill per month using window functions

 Clinic System
- Revenue analysis by sales channel
- Top 10 valuable customers
- Monthly revenue, expense, and profit calculation
- Most profitable clinic per city
- Second least profitable clinic per state

 Techniques Used
- JOINs (INNER, LEFT)
- Aggregations (SUM, COUNT)
- Window Functions (RANK, ROW_NUMBER)
- Date filtering

 📊 Excel Analysis

 Key Tasks
- Mapped `ticket_created_at` using `cms_id`
- Calculated outlet-wise ticket counts:
  - Same day closure
  - Same hour closure

 Approach
- Used VLOOKUP / INDEX-MATCH
- Created helper columns (Date & Hour)
- Applied COUNTIFS for conditional analysis

---
 🐍 Python Implementation

 1. Time Conversion
Converts minutes into human-readable format.

**Examples:**
- 130 → 2 hrs 10 minutes
- 110 → 1 hr 50 minutes


2. Remove Duplicates
Removes duplicate characters while preserving order.

**Example:**
- Input: programming  
- Output: progamin

---

🚀 Key Highlights

- Clean and optimized SQL queries
- Proper use of window functions
- Accurate Excel formulas
- Efficient Python logic
- Edge cases handled

---
 🔗 Submission Links

- GitHub Repository:https://github.com/annapurna-bheri/PlatinumRx_Data_Analyst_Assignment/tree/main
- Spreadsheet Link:https://drive.google.com/file/d/14vIa8G7oElwh8cIo-eZeUG0LoWEOeMKQ/view?usp=sharing
- Screen Recording:https://docs.google.com/spreadsheets/d/1Rgikw02ea3GNTkB-L7XAGnzUCpKZYqSM/edit?usp=sharing&ouid=113738517205720210486&rtpof=true&sd=true
  
Author
Annapurna Bheri
