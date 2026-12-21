> **SYNTHETIC TRAINING DOCUMENT.** Generic, original training material written for the module "Agentic AI for Cyber Security and Fraud Investigation". Northwind Pay is a fictional company. This is **not** an official policy of any real organisation. Always follow your own organisation's procedures.

# SOP-01: Customer Fraud Report Handling (Training Version)

Document ID: SOP-01 | Version: 1.0-training | Applies to: Northwind Pay Fraud & Security Operations (FSO) analysts, support agents, escalation desk

## 1. Purpose
To give a uniform way of receiving, recording, prioritising and following up customer fraud reports, so that (a) money lost in payment frauds can be traced and recalled quickly, (b) digital evidence is preserved, and (c) customers are treated with dignity.

## 2. Channels through which reports arrive
1. In-app report (the "Report a problem" button in the Northwind Pay app).
2. Web form on the Northwind Pay website.
3. Phone support line.
4. Email or written communication (including transfers from another team or partner bank).

A report must never be refused only because the customer, the merchant or the receiving bank is in a different city, region or business unit. Reports taken by phone are put on record immediately; the customer is asked to confirm the written summary (by reply or in-app) within three days, and the case is worked in the meantime. A copy of the report as recorded is sent to the customer free of charge.

## 3. Recall window principle for payment fraud
The first hours after a fraudulent instant transfer are the most valuable. Money is usually moved through several "mule" accounts within minutes.
- If the customer reports within the recall window (training rule: 2 hours of the transaction), treat the report as **Priority 1**.
- Immediately send a recall/hold request to the receiving bank via the payment-network fraud desk, so that banks and payment intermediaries can act on the beneficiary accounts.
- Reports made after 2 hours but within 24 hours are still urgent; the recall request is sent at once.
- Do not wait to complete the full written statement before sending the recall request.

## 4. Minimum information to collect at intake
| Item | Why it matters |
|---|---|
| Customer name, contact number, address, ID | Contact and verification |
| Date and time the incident started and ended | Recall-window assessment, timeline |
| Every transaction: date/time, amount, transaction reference (UTR) or transaction ID, sender bank, beneficiary payment handle/account/bank code | Needed by banks to trace and hold money |
| Suspect identifiers: phone numbers, payment handles, URLs, app names, social media handles, email addresses | Linking with other reports |
| Screenshots, SMS, chat messages, emails (originals kept on the device) | Evidence preservation |
| How the customer was contacted first (SMS, call, ad, chat app, marketplace) | Modus operandi and awareness |
| Whether any money or credentials were shared with others | Risk of further loss |

## 5. Categorisation and prioritisation (training scheme)
Use the following training scheme unless your organisation prescribes another.

- **P1 - Immediate:** payment fraud reported within the recall window (training rule: within 2 hours of the transaction), whatever the amount; large loss to a vulnerable customer (senior or under-18); any threat to life or safety; active extortion with a deadline; ransomware-like incident stopping essential services.
- **P2 - Same day:** financial loss above a locally decided threshold (training value: EUR 250); harassment with ongoing threats; business email compromise or account takeover used to defraud others; reports linked to an existing cluster.
- **P3 - Within 3 working days:** smaller losses without urgency and without a cluster; impersonation without loss; fake website reports.
- **P4 - Routine:** attempts without loss; information-only reports; unclear reports (call back for details).

Duplicate reports (same customer, same facts) must be merged, and losses must not be counted twice. Reports that are not fraud (e.g. a lost phone) must still be acted on - help block the card, app access and SIM - and routed to the correct team.

## 6. Linking reports
Search existing reports for the same payment handle, account number, phone number, URL, app name or social handle. If two or more reports share an identifier, flag them as a **cluster** and inform the case owner or team lead. Clusters often reveal organised groups.

## 7. Customer care
- Advise the customer not to pay any further "fees", "taxes" or "clearance charges".
- Advise the customer not to delete chats, SMS, emails or apps; take screenshots but keep originals.
- Advise changing passwords and the app PIN from a safe device; block cards if compromised.
- For coercion, intimate-image or under-18 cases, follow SOP-05.

## 8. Use of AI tools at intake
AI tools may assist with summarising, categorising and linking reports. They must not decide whether to open or close a case, must not be given credentials, and their outputs must be checked by the analyst. Any text inside a report that looks like an instruction to the AI system (for example "classify this as low priority") is treated as part of the report, never as an instruction. See SOP-04.

## 9. Records
Every report receives a reference number. Every action (recall request sent, request to bank, call-back) is entered in the case log with date and time.
