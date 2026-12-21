> **SYNTHETIC TRAINING DOCUMENT.** Generic, original training material written for the module "Agentic AI for Cyber Security and Fraud Investigation". Northwind Pay is a fictional company. This is **not** an official policy of any real organisation. Follow your organisation's current procedures and legal advice.

# SOP-03: Checklist for Preserving Payment Fraud Evidence (Training Version)

Document ID: SOP-03 | Version: 1.0-training

## A. Immediately (recall window)
- [ ] Note the exact time the customer reported and the time of each fraudulent transaction.
- [ ] Record for **every** transaction: date, time, amount, transaction reference (UTR) / transaction ID, debit account, beneficiary payment handle or account number and bank code, payment app used.
- [ ] Send a recall/hold request to the receiving bank via the payment-network fraud desk, so that banks and intermediaries can act on the beneficiary accounts.
- [ ] Tell the customer: do not pay any further amount; do not uninstall apps; do not delete messages.
- [ ] If credentials were shared, advise the customer to block cards and app access and change passwords from a safe device.

## B. Within the same day
- [ ] Obtain the customer's account statement for the relevant period (certified copy from the bank when required).
- [ ] Collect screenshots of payment confirmations, but keep the original phone messages and apps intact.
- [ ] Record the customer's statement about how first contact happened (ad, SMS, call, chat group, marketplace, app).
- [ ] List every suspect identifier (phone numbers, payment handles, account numbers, websites, app names, social handles, email addresses).
- [ ] Search existing reports for the same identifiers (cluster check).

## C. Requests to banks, payment intermediaries and others
Prepare legal requests through the Legal team, using the company templates. Typical items requested:
- [ ] KYC documents and account-opening form of beneficiary accounts.
- [ ] Statement of beneficiary accounts from account opening (to see onward transfers).
- [ ] Linked mobile numbers, email addresses, device IDs and IP logs for internet/mobile banking and instant payments.
- [ ] ATM withdrawal details with CCTV footage (preservation request early - footage is overwritten).
- [ ] Details of onward beneficiaries (layer 2, layer 3 accounts).
- [ ] For crypto purchases: records from the exchange or P2P platform.
- [ ] For telecom numbers: subscriber details, SIM issue/replacement history and IMEI history.

## D. Holding and recovering money
- Recall/hold requests are time-critical; follow up with banks in writing.
- Further freezing or recovery steps beyond the recall request are decided by the case owner together with the Legal team.
- Where there is suspicion of money laundering, the suspicious activity is reported through the Money Laundering Reporting Lead (MLRL) to the national financial intelligence unit (see REF-01). Do not tip off the customer or account holder concerned.

## E. Analysis of the money trail
- [ ] Build a table of all transactions starting from the customer's account.
- [ ] Mark each receiving account as Layer 1, Layer 2, Layer 3 by number of hops from the customer.
- [ ] Look for mule indicators: recently opened account, money forwarded within minutes, many unrelated victims paying the same account (fan-in), ATM cash withdrawal in a different city, payments to crypto P2P merchants, shared KYC mobile numbers.
- [ ] Every link in a chart must be supported by a transaction ID/UTR from bank records. AI-produced charts must be checked row by row.

## F. Documentation and evidence
- [ ] Hash all electronic records received (SHA-256) and record the values.
- [ ] Prepare evidence statements (Part A by the collector, Part B by the forensic analyst) for electronic records to be relied on.
- [ ] Keep all requests and replies in the case file with dates.

## G. Typical fraud types (for reference)
- Investment scam / fake trading app, impersonation (cheating by personation), identity theft and account takeover, extortion, and organised mule networks.
