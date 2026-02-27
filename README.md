# Bitcoin Custody & Liquidity Risk Simulator
### Built with Azure SQL and Power BI | Modeled on Digital Bank Operations

## Project Overview
This project simulates how a Bitcoin custody bank manages liquidity and financial risk. 
Built entirely from scratch using Azure SQL for data and calculations, and Power BI for visualization.

## Why I Built This
I wanted to understand the financial risk framework behind companies like Xapo Bank — 
how they monitor Bitcoin holdings, manage liquidity reserves, and stress test against market crashes.

## What's Inside
- 8 SQL tables covering customers, wallets, custody holdings, transactions and risk metrics
- 20 global customers across institutional and retail segments
- Bitcoin price data from January to December 2024 ($42K to $102K)
- 6 SQL Views doing all FP&A calculations automatically

## Dashboard Pages
1. **Custody Overview** — 353 BTC under custody worth $36M across 20 global customers
2. **Liquidity Risk Monitor** — Reserve ratio declined from 24.5% to 19.8%, triggering a regulatory breach
3. **Concentration Risk** — UAE institutional client holds 25% of total portfolio
4. **Stress Test Scenarios** — Black Swan 80% BTC drop causes $39M liquidity impact

## Key Insights
- Reserve ratio breached the 20% minimum threshold in December 2024
- Top 3 customers hold over 60% of total assets — high concentration risk
- Bank remains solvent under mild and moderate crash scenarios but reaches Critical status under Black Swan event

## Tools Used
- Azure SQL Database
- Azure Data Studio
- Microsoft Power BI Desktop

## Skills Demonstrated
- SQL database design and data modeling
- Financial risk calculation using SQL Views
- FP&A concepts — liquidity ratios, concentration risk, stress testing
- Data visualization and dashboard design
