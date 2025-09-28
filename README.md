# Banking Transaction Analysis Project Report
# Title:  Banking Transaction Analysis using SQL
Description:
The objective of this project was to assist the bank’s fraud detection team in identifying potentially suspicious transactions and unusual customer behaviors using SQL queries.
Utilized SQL as the primary tool to extract and analyze information from customer, account, and transaction databases.
Developed and deployed a suite of over 10 specialized SQL queries, specifically designed to flag financial anomalies like structuring, high-velocity transactions, dormant account usage, and suspicious cross-border transfers.
The project’s outcomes directly enhanced the organization's fraud detection and regulatory compliance frameworks.
Technical Skills Demonstrated
Advanced SQL querying including JOIN, GROUP BY, window functions, and conditional filtering.
Complex time-based and pattern analysis on transactional data.
Data aggregation and summarization to identify behavioral anomalies.
Integration of multiple relational tables for comprehensive fraud analytics.
Database Schema
Customers: (customer_id, name, address, account_open_date)
Accounts: (account_id, customer_id, account_type, balance, open_date)
Transactions:  (transaction_id, account_id, transaction_date, amount,               
                            transaction_type, recipient_account)

Key SQL Tasks and Solutions
1.High-Value Transactions
oList all transactions above $10,000 in the last month, ordered by amount descending.
oPurpose: Detect large transfers that require scrutiny.
2.Customers with Multiple Accounts
oFind customers having more than 5 accounts.
oPurpose: Identify potentially complex customer profiles.
3.Average Daily Balance
oCalculate the average daily balance for each account in the current month.
oPurpose: Assess account activity and liquidity.
4.Dormant Accounts
oList accounts with no transactions in the last 12 months.
oPurpose: Identify inactive or abandoned accounts.
5.Negative Balances
oFind accounts with negative balances.
oPurpose: Detect overdrafts or suspicious withdrawals.
6.Top Customers by Balance
oList the top 10 customers by total account balance.
oPurpose: Focus on high-net-worth clients.
7.New Accounts with Large Initial Deposits
oFind accounts opened in the last 30 days with initial deposits over $5,000.
oPurpose: Spot potentially unusual account funding.
8.Customers with Multiple Account Types
oIdentify customers holding both checking and savings	 accounts.
oPurpose: Profile customer product usage.
9.Transactions Just Below Reporting Threshold
oIdentify transactions exactly $9,999 (just below $10,000 reporting threshold).
oPurpose: Detect possible structuring to avoid reporting.
10.Rapid-Fire Transactions
oFind accounts with 3 or more transactions within 5 minutes.
oPurpose: Spot rapid activity indicative of fraud or layering.
11.Late-Night ATM Withdrawals
oIdentify accounts with ATM withdrawals between midnight and 5 AM.
oPurpose: Detect unusual withdrawal patterns.


12.Frequent Transactions to Same Recipient
oFind accounts making multiple transactions to the same recipient (2+ times).
oPurpose: Detect collusion or repetitive fund transfers.

13.Round-Number Transactions
oDetect accounts with multiple transactions of round amounts (e.g., divisible by 1,000).
oPurpose: Identify potential structuring or laundering behavior.


Impact and Benefits
Improved fraud detection accuracy by highlighting suspicious transaction patterns.
Enabled proactive monitoring of high-risk activities.
Enhanced ability to comply with regulatory requirements by identifying transactions near reporting thresholds.
Provided actionable insights to risk management and compliance teams.

