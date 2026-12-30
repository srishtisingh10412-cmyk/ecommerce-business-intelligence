# ecommerce-business-intelligence
End-to-end analysis of a UK online retailer: SQL, Python, Excel and Power BI
# E-commerce Business Intelligence

End-to-end analysis of a UK online gift retailer's transactions (Dec 2009 – Dec 2011): data cleaning in Python, querying in SQL, analysis in Excel, and an interactive Power BI report.

![Power BI overview] <img width="1034" height="546" alt="executive overview power bi" src="https://github.com/user-attachments/assets/769aad2d-c2ce-484a-b32e-487bdfe3d830" />
)

## Business questions
- How has revenue changed month to month, and when are the peaks?
- Which products, countries, and customers drive revenue?
- How loyal are customers, and how much do they spend?
- How big are cancellations and stock write-offs?

## Key findings
- **£20.47M** gross revenue from **40,076 orders** and **5,878 identified customers** (average order value **£510.66**).
- Peak month: **Nov 2011 (£1.50M)**. Sales ramp up every September–November.
- The UK accounts for about **85%** of revenue.
- **72.4%** of customers ordered more than once.
- About 15% of revenue comes from guest orders with no Customer ID.
- Cancellations: **£716K** on merchandise lines (£1.46M including operational entries).

## Tools
Python ([libraries]) · MySQL · Excel (PivotTables, Data Model) · Power BI (DAX, Power Query)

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
Large files are in the [Releases page] [sha256:7db7a7c8a8ef534a43ad28a2726d05def180237930672c4587261fd6cb4f6faa:](https://github.com/srishtisingh10412-cmyk/ecommerce-business-intelligence/releases/tag/v1.0) the Excel workbook.

## Data notes and limitations
- Revenue is **gross**: it still includes some orders that were later cancelled (for example, a £168K order, invoice C581484).
- Operational entries (Manual, postage, bank charges, fees) are excluded from product analysis.
- The returns file contains **stock write-offs in units** with no £ value, so it is not a customer-returns analysis.
- December 2011 is a partial month (data ends 9 Dec).

## Dataset
See [`Data/dataset_source.md`]
### Dataset
- **Name:** E-Commerce Sales Analytics Dataset (by Shair Khan)
- **Source / Download Link:** [https://www.kaggle.com/datasets/datascikhan/e-commerce-sales-and-customer-analytics](https://www.kaggle.com/datasets/datascikhan/e-commerce-sales-and-customer-analytics)
- **Year Downloaded:** 2026
- **License:** CC0: Public Domain
- **Note: raw data is not included because of its size**
## Author
Srishti · [LinkedIn link: https://www.linkedin.com/in/srishti-b73933370/]
