# E-commerce Business Intelligence

End-to-end analysis of a UK online gift retailer's transactions (Dec 2009 – Dec 2011): data cleaning in Python, querying in SQL, analysis in Excel, and an interactive Power BI report.

<img width="1034" height="546" alt="Executive overview Power BI dashboard" src="https://github.com/user-attachments/assets/769aad2d-c2ce-484a-b32e-487bdfe3d830" />

## Business questions
- How has revenue changed month to month, and when are the peaks?
- Which products, countries, and customers drive revenue?
- How loyal are customers, and how much do they spend?
- How big are cancellations and stock write-offs?

## Key findings
- **£20.47M** gross revenue from **40,076 orders** and **5,878 identified customers** (average order value **£510.66**).
- **Peak month:** Nov 2011 (**£1.50M**). Sales ramp up every September–November.
- **Geographic concentration:** The UK accounts for about **85%** of revenue.
- **Customer loyalty:** **72.4%** of *identified* customers ordered more than once.
- **Guest orders:** About **15%** of revenue comes from orders with no Customer ID.
- **Cancellations:** **£716K** on merchandise lines (**£1.46M** including operational entries).

## Tools
Python (libraries) · MySQL · Excel (PivotTables, Data Model) · Power BI (DAX, Power Query)

## Project structure
| Folder | Contents |
|---|---|
| `Python/` | Cleaning and exploration notebook |
| `SQL/` | Queries for KPIs, products, customers, returns |
| `Excel/` | Workbook notes and download link |
| `PowerBI/` | DAX measures and report download link |
| `Screenshots/` | Dashboard images |
| `Data/` | Dataset source and small processed files |

## Downloads
Large files (including the Excel workbook) are available on the [Releases page](https://github.com/srishtisingh10412-cmyk/ecommerce-business-intelligence/releases/tag/v1.0).

## Data notes and limitations
- Revenue figures above are **gross**: they still include orders that were later cancelled (for example, a £168K order, invoice `C581484`).
- Operational entries (Manual, postage, bank charges, fees) are excluded from product analysis.
- The returns file contains **stock write-offs in units** with no £ value, so it is not a customer-returns analysis.
- December 2011 is a partial month (data ends 9 Dec).

## Dataset
- **Name:** E-Commerce Sales Analytics Dataset (by Shair Khan)
- **Source:** [Kaggle – E-Commerce Sales Analytics](https://www.kaggle.com/datasets/datascikhan/e-commerce-sales-and-customer-analytics)
- **Year downloaded:** 2026
- **License:** CC0: Public Domain
- **Note:** Raw data is not included because of its size. Full details are in `Data/dataset_source.md`.

## Author
Srishti · [LinkedIn](https://www.linkedin.com/in/srishti-b73933370/)
