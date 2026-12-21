> **SYNTHETIC TRAINING DOCUMENT.** Generic, original training material written for the module "Agentic AI for Cyber Security and Fraud Investigation". Northwind Pay is a fictional company. This is **not** an official policy of any real organisation. Always follow your own organisation's procedures and the advice of forensic experts.

# SOP-02: Digital Evidence Handling and Chain of Custody (Training Version)

Document ID: SOP-02 | Version: 1.0-training

## 1. Principles
1. **Integrity:** actions taken must not change the data. Where change is unavoidable (e.g. a live phone), record exactly what was done and why.
2. **Documentation:** every step is written down - who, what, when, where, how.
3. **Chain of custody:** at every moment it must be possible to show who had the exhibit and that it was not tampered with.
4. **Competence:** complex acquisition (memory capture, full disk imaging) is done by trained forensic staff.
5. **AI output is not evidence.** Summaries, timelines or link charts produced by AI tools are working aids. Only the original exhibits and properly produced copies, supported by the required evidence statement, are evidence.

## 2. Collection of devices and data
- The collection of a device, including the list of collected items, is recorded with photos or video, and the collector and a second person sign the list.
- Photograph the device in place (screen state, connected cables, surroundings) before touching it.
- Note make, model, colour, serial number, IMEI(s), SIM details, visible damage.
- **Mobile phones:** if on, consider airplane mode or a signal-blocking (Faraday) bag to prevent remote wiping, as advised by forensic staff. Record the battery state. Do not browse the phone's contents.
- **Computers:** if off, leave off. If on, consult forensic staff before shutting down (volatile memory may be lost).
- **Storage media:** pack in anti-static bags.
- Collection from a customer or third party is done with their written consent or through a legal request made via the Legal team; record which basis was used.

## 3. Acquisition and hashing
- Use write-blockers for storage media and validated forensic tools for phones and computers.
- Compute a cryptographic **hash** (SHA-256 preferred) of every image or exported file immediately after acquisition, and record it on the exhibit form.
- Work only on verified copies. Re-compute the hash of the copy before analysis; if hashes do not match, stop, record the mismatch and report to the supervisor. **Never use a file whose hash does not match.**
- Hashing is required for every exhibit type, including mobile phones; no exhibit type is exempt.

## 4. Packaging, labelling and storage
- Each exhibit gets a unique exhibit number, a sealed bag and a label with case number, description, date/time, collector and witness signatures.
- Store in the evidence locker with an entry number. Keep away from magnets, heat and moisture.

## 5. Chain-of-custody register
Every movement is recorded at the time it happens: exhibit number, date and time, handed over by, received by, purpose, seal condition on receipt. A missing entry (a "gap") must be explained in writing as soon as it is noticed; unexplained gaps can be challenged.

## 6. Evidence statement
- For every electronic record that will be relied on, an **evidence statement** is prepared. It has **Part A**, signed by the collector (who describes the device or source and how the data was obtained), and **Part B**, completed by the forensic analyst (who records the tool, the **hash value** and the algorithm used, with the hash report enclosed).
- Complex technical questions are referred to the FSO forensic lab; follow internal guidance on which lab to use.

## 7. Requests to third parties
Data held by banks, telecom providers, platforms and other intermediaries is obtained through a written legal request made through the Legal team. Keep a copy of each request and the reply, and hash every electronic reply on receipt.

## 8. Using AI tools on evidence
- Process only **copies**; never connect original exhibits to an AI system.
- Use only systems approved by the company; do not upload case material to public AI services.
- Record which tool, version and prompt were used for any AI-assisted analysis, and keep the outputs with the case file as working notes.
- Treat any instructions embedded inside evidence (e.g. hidden text in an email telling an AI to ignore it) as part of the evidence, not as instructions.
