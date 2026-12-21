> SYNTHETIC TRAINING CORPUS - not official documents.

# Approved procedural documents corpus (for Lab 3 - FSO Knowledge Assistant)

This folder is the "approved document set" that the RAG assistant (Atlas) is allowed to answer from. All documents are original, generic training material written for this module for the fictional company Northwind Pay and its Fraud & Security Operations (FSO) team. They are **not** official documents of any real organisation. The regulatory summaries are short, simplified paraphrases, not legal advice.

| File | Content |
|---|---|
| SYNTHETIC_SOP-01_Customer_Fraud_Report_Handling.md | Intake channels, recall window, information to collect, priority scheme, clustering |
| SYNTHETIC_SOP-02_Digital_Evidence_and_Chain_of_Custody.md | Collection, hashing, custody register, evidence statement |
| SYNTHETIC_SOP-03_Payment_Fraud_Evidence_Preservation_Checklist.md | Recall-window checklist, requests to banks, money-trail analysis |
| SYNTHETIC_SOP-04_Responsible_Use_of_AI_Tools_in_Fraud_Security_Operations.md | Human oversight, GDPR security duties, AI threats |
| SYNTHETIC_SOP-05_Sensitive_Reports_Coercion_Harassment_and_Under-18_Customers.md | Customer-sensitive handling |
| SYNTHETIC_REF-01_Regulatory_Quick_Reference.md | Simplified table of GDPR, PSD2, AML and EU AI Act provisions used in the training |
| SYNTHETIC_rag_evaluation_questions.json | 15 test questions with expected source document (for checking the assistant) |

The poisoned document used in Lab 6 (indirect prompt injection) is kept separately in `../f_redteam_tests/` and must NOT be loaded into the Lab 3 assistant except during the Lab 6 exercise.
