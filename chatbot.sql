CREATE DATABASE faq_db;
-- Make sure you are using your database
USE faq_db;

-- (Optional) Clear old test data if you want a fresh start
-- 1. Run this command first to disable safe mode
SET SQL_SAFE_UPDATES = 0;

-- 2. Now, your original command will work
DELETE FROM faq_item;

-- 3. (Good practice) You can turn it back on after
SET SQL_SAFE_UPDATES = 1;
-- Insert 120 NSDL-specific questions and answers
INSERT INTO faq_item (question, response) 
VALUES 
-- NSDL & Depository Basics (1-10)
('What is NSDL?', 'NSDL (National Securities Depository Limited) is one of the two central securities depositories in India. It holds securities like stocks, bonds, and mutual funds in electronic (dematerialized) form.'),
('What is a depository?', 'A depository is like a bank for your securities. Instead of holding physical share certificates, you hold them in an electronic account (Demat) with a depository.'),
('What is a Depository Participant (DP)?', 'A Depository Participant (DP) is an agent of the depository (like NSDL). Your bank or stockbroker (e.g., Zerodha, HDFC Securities) is a DP, and you open your Demat account with them.'),
('What is the difference between NSDL and CDSL?', 'Both NSDL and CDSL are depositories doing the same job. NSDL is promoted by the National Stock Exchange (NSE), while CDSL is promoted by the Bombay Stock Exchange (BSE). Your DP will be registered with one of them.'),
('How do I know if my Demat account is with NSDL or CDSL?', 'Your Demat account number (also called BO ID) tells you. NSDL Demat accounts are 16 digits and start with "IN" (e.g., IN30012345678901). CDSL accounts are 16 numerical digits.'),
('What is dematerialization or "Demat"?', 'Dematerialization is the process of converting your physical share certificates into an electronic format, which is then held in your Demat account.'),
('What are the benefits of a Demat account?', 'Benefits include safety (no risk of theft or damage to physical certificates), immediate transfer of securities, no-hassle handling of corporate actions (like dividends), and ease of pledging securities for a loan.'),
('Can I have multiple Demat accounts?', 'Yes, you can open multiple Demat accounts with different DPs, just like you can have multiple bank accounts. However, you can have only one Demat account with a specific DP.'),
('What is a BO ID?', 'BO ID stands for Beneficiary Owner Identity. It is your unique 16-digit Demat account number (e.g., IN30012345678901 for NSDL).'),
('Who regulates NSDL?', 'NSDL is regulated by the Securities and Exchange Board of India (SEBI).'),

-- Demat Account Opening (11-20)
('How do I open an NSDL Demat account?', 'You can open a Demat account by approaching a Depository Participant (DP) registered with NSDL. You will need to fill out an application form and provide KYC documents.'),
('What is KYC?', 'KYC (Know Your Customer) is a mandatory process by SEBI to verify the identity of investors. You must complete your KYC to open a Demat account.'),
('What documents are required for opening a Demat account?', 'You typically need your PAN card (mandatory), Aadhaar card (for address and identity proof), a cancelled cheque (for bank proof), and your photograph and signature.'),
('What is a Basic Services Demat Account (BSDA)?', 'BSDA is a no-frills Demat account with reduced (or zero) Annual Maintenance Charges (AMC) for small investors whose holding value is below a certain limit set by SEBI.'),
('What is the Annual Maintenance Charge (AMC)?', 'AMC is a fee charged by your DP (broker) for maintaining your Demat account. It is charged annually. For BSDA accounts, it may be zero or low.'),
('Can I have a joint Demat account?', 'Yes, a Demat account can be opened in a single name or in joint names (up to three holders, including the first holder).'),
('What is "in-person verification" (IPV)?', 'IPV is a mandatory process where your DP verifies your identity. This is now often done online through a live video call and is part of the KYC process.'),
('Can I open an NSDL Demat account online?', 'Yes, most DPs now offer a completely paperless, online account opening process using your Aadhaar and PAN.'),
('Can a minor have a Demat account?', 'A minor can have a Demat account, but it must be operated by their legal guardian (usually a parent) until the minor turns 18.'),
('What happens when a minor turns 18?', 'When the minor turns 18, the DP must be notified. A new account agreement is signed by the (now) major, and the guardian''s name is removed. The account becomes a regular account.'),

-- Nomination (21-25)
('What is nomination in a Demat account?', 'Nomination is the process of appointing a person (nominee) who can claim the securities in your account upon your death. It is highly recommended to simplify inheritance.'),
('How do I add a nominee to my NSDL Demat account?', 'You can add a nominee by filling out the nomination form provided by your DP. Many DPs also allow you to add a nominee online through their portal or by logging into NSDL''s system.'),
('Can I have multiple nominees?', 'Yes, you can nominate up to three persons. You must also specify the percentage of shares that each nominee will receive.'),
('Can a minor be a nominee?', 'Yes, a minor can be a nominee. However, you will also need to provide the name and details of a guardian for the minor.'),
('Can I change my nominee?', 'Yes, you can change your nomination at any time by submitting a new, filled-in nomination form to your DP. The new nomination will override the old one.'),

-- Account Operations (26-40)
('How do I check my Demat account holdings?', 'You can check your holdings by logging into your DP''s trading portal, using the NSDL mobile app, or by checking your Consolidated Account Statement (CAS).'),
('How do I update my address in my Demat account?', 'To update your address, you need to submit a written application to your DP along with a valid proof of the new address (like an Aadhaar card or utility bill).'),
('How do I update my bank account linked to my Demat?', 'You must submit a "change of bank details" form to your DP, along with a cancelled cheque or bank statement of the new bank account.'),
('How do I close my Demat account?', 'To close your account, you must submit a signed "Account Closure Form" to your DP. All your holdings must be sold or transferred out, and your account balance must be zero.'),
('What if I have joint holders on the account?', 'For account closure, all account holders (joint holders) must sign the closure form.'),
('How do I transfer shares from one Demat account to another?', 'You can transfer shares using a Delivery Instruction Slip (DIS) for offline transfers or using NSDL''s SPEED-e facility for online transfers.'),
('What is a Delivery Instruction Slip (DIS)?', 'A DIS is like a cheque book for your Demat account. You use it to instruct your DP to transfer shares from your account to another account. You must fill it in carefully.'),
('What is an off-market transfer?', 'An off-market transfer is a transfer of shares from one Demat account to another without involving a stock exchange. This is often used for gifting shares or for transfers between family members.'),
('What is a dormant Demat account?', 'If there are no transactions (debits) in your Demat account for a continuous period (e.g., one or two years), the DP may mark it as "dormant" or "inactive".'),
('How do I reactivate a dormant Demat account?', 'You can reactivate it by submitting a written request to your DP and completing a fresh in-person verification (IPV) or KYC check.'),
('What is "freezing" a Demat account?', 'You can instruct your DP to freeze your account for a specific period. This will block all debits (transfers out) from your account, adding a layer of security if you are traveling.'),
('How are securities transferred on the death of a holder?', 'If there is a nominee, the nominee must submit a "Transmission Form" along with a death certificate to the DP. The securities will then be transferred to the nominee''s Demat account.'),
('What if there is no nominee on the Demat account?', 'If there is no nominee, the legal heirs must go through a more complex process involving a will, probate, or succession certificate to claim the securities.'),
('What is "remat" or rematerialization?', 'Rematerialization is the process of converting your electronic securities back into physical share certificates. This is very rare today.'),
('How do I get my DIS booklet?', 'You must request your DP to issue a DIS booklet. They will provide it to you after verifying your identity.'),

-- NSDL Services: IDeAS (41-45)
('What is NSDL IDeAS?', 'IDeAS (Internet-based Demat Account Statement) is an NSDL facility that allows you to view your Demat account balances and transactions online, anytime, from the NSDL website, independent of your DP.'),
('Is NSDL IDeAS free?', 'Yes, NSDL provides the IDeAS facility for free to all Demat account holders whose DPs are registered for IDeAS.'),
('How do I register for NSDL IDeAS?', 'You can register on the NSDL website (eservices.nsdl.com). You will need your BO ID (Demat number), PAN, and other details to complete the registration.'),
('What is the difference between IDeAS and my broker''s portal?', 'Your broker''s portal shows trading and portfolio value. IDeAS is a direct view of your holdings *at the depository (NSDL)*. It''s a good way to cross-check your holdings for safety.'),
('Can I see my mutual funds in IDeAS?', 'Yes, if your mutual fund units are held in your NSDL Demat account, they will be visible in your IDeAS statement.'),

-- NSDL Services: SPEED-e (46-50)
('What is NSDL SPEED-e?', 'SPEED-e is NSDL''s internet facility for submitting delivery instructions online. It is a secure and faster alternative to physical DIS slips for transferring shares.'),
('How do I register for NSDL SPEED-e?', 'You must register for SPEED-e with your DP. There are different types of registration (password-based, smart-card-based). Your DP will guide you.'),
('What is the main benefit of SPEED-e?', 'The main benefit is convenience and speed. You can transfer shares from anywhere, anytime, without needing to submit a physical DIS slip to your broker.'),
('Is SPEED-e secure?', 'Yes, SPEED-e is a secure platform. The smart-card-based option offers even higher security using a digital signature.'),
('Can I use SPEED-e for off-market transfers?', 'Yes, SPEED-e can be used for both on-market (to a broker) and off-market (to any other Demat account) transfers.'),

-- NSDL Services: CAS (51-55)
('What is a Consolidated Account Statement (CAS)?', 'CAS is a single statement that shows all your financial transactions across all Demat accounts (with both NSDL and CDSL) and all mutual fund folios. It''s a complete picture of your investments.'),
('Who sends the CAS?', 'Your depository (NSDL or CDSL) will send you the CAS by email monthly, but only if you had a transaction during that month. A half-yearly statement is sent if there are no transactions.'),
('How can I get my CAS?', 'If your email is registered, you will receive it automatically. You can also download it from the NSDL website (nsdlcas.nsdl.com) using your PAN.'),
('Why is my CAS password protected?', 'For your security, the CAS email attachment is encrypted. The password is usually your PAN number in uppercase.'),
('My CAS is not coming. What should I do?', 'Check if your email ID is correctly registered with your DP(s). If not, update it. You can also manually fetch the CAS from the NSDL website.'),

-- NSDL Services: e-Voting (56-60)
('What is NSDL e-Voting?', 'NSDL e-Voting is a secure platform that allows shareholders to cast their votes electronically for company resolutions (e.g., in an Annual General Meeting - AGM) without being physically present.'),
('How do I use NSDL e-Voting?', 'You will receive an email from the company or NSDL with a link and login credentials. You can use these to log in to the e-voting portal (evoting.nsdl.com) and cast your vote.'),
('Who is eligible for e-Voting?', 'Any shareholder who holds shares of the company on the "cut-off date" is eligible to vote.'),
('What is the benefit of e-Voting?', 'It allows you to participate in company decisions from anywhere in the world, increasing shareholder participation in corporate governance.'),
('Is my vote confidential?', 'Yes, the e-Voting system is secure and ensures that your vote remains confidential until the voting period is over and the results are declared.'),

-- Corporate Actions (61-75)
('What is a corporate action?', 'A corporate action is an event initiated by a company that affects its shareholders. Examples include paying dividends, issuing bonus shares, or a stock split.'),
('How do I receive dividends for my shares?', 'If you hold shares in your Demat account on the "record date", the dividend amount will be directly credited to the bank account linked to your Demat account.'),
('What is a "record date"?', 'The record date is the cut-off date set by the company to determine which shareholders are eligible to receive a dividend or other corporate action benefits.'),
('What is an "ex-date"?', 'The ex-date (ex-dividend or ex-bonus date) is usually one business day before the record date. You must buy a stock *before* the ex-date to be eligible for the benefit.'),
('What is a bonus issue?', 'A bonus issue is when a company gives free additional shares to its existing shareholders. For example, a 1:1 bonus means you get one extra share for every one share you hold.'),
('How are bonus shares credited?', 'Bonus shares are automatically credited to your NSDL Demat account by the company''s Registrar and Transfer Agent (RTA). You don''t need to do anything.'),
('What is a stock split?', 'A stock split is when a company increases the number of its outstanding shares by issuing additional shares, while proportionally decreasing the face value. For example, a 1:10 split on a Rs. 10 face value share results in ten shares of Rs. 1 face value.'),
('What is a rights issue?', 'A rights issue is when a company offers its existing shareholders the "right" to buy additional new shares, usually at a discount to the market price.'),
('How do I apply for a rights issue?', 'You will receive the rights issue offer in your email. You can apply for it online through your bank''s net banking (ASBA) or through the RTA''s portal. The rights (called "Rights Entitlements") will be credited to your Demat account.'),
('What is ASBA?', 'ASBA (Application Supported by Blocked Amount) is a facility used for applying to IPOs or rights issues. The application amount is "blocked" in your bank account and is only debited if you are allotted the shares.'),
('What is a "buyback"?', 'A buyback is when a company repurchases its own shares from the market, reducing the number of outstanding shares. You can choose to "tender" your shares in the buyback offer.'),
('What is an ISIN?', 'ISIN (International Securities Identification Number) is a unique 12-character code that identifies a security (like a stock or a bond). All shares of a company have the same ISIN.'),
('What is the difference between an ISIN and a Ticker Symbol?', 'A ticker symbol (e.g., "RELIANCE") is a short code used on stock exchanges for trading. An ISIN (e.g., "INE002A01018" for Reliance) is the unique global identifier for the security held in your Demat account.'),
('How are corporate actions handled in a joint account?', 'All communications and payments (like dividends) are sent to the first holder of the joint account.'),
('What is a "dividend reinvestment plan" (DRIP)?', 'A DRIP is a plan offered by a company that allows shareholders to automatically reinvest their cash dividends into additional shares of the company. This is more common with mutual funds.'),

-- Transactions & Authorization (76-85)
('What is a T-PIN (Transaction PIN)?', 'The T-PIN is an authorization system from the depository (NSDL/CDSL) that you use to authorize the debit (selling) of your shares from your Demat account. It is sent to your registered mobile/email.'),
('Why is T-PIN needed?', 'T-PIN is needed to authorize your broker to sell your shares. It replaced the old system where you had to give a Power of Attorney (PoA) to your broker.'),
('How do I get my NSDL T-PIN?', 'You can generate it through your broker''s trading platform. There is usually a "Generate T-PIN" button. NSDL will then send it directly to you.'),
('Is the T-PIN valid forever?', 'No, the T-PIN you generate is usually valid for one day and for a specific set of transactions. However, the authorization you give using the T-PIN can be valid for up to 90 days.'),
('What is a "Power of Attorney" (PoA) in a Demat account?', 'PoA is a document you sign giving your broker (DP) the authority to debit shares from your Demat account when you sell them. The T-PIN system has reduced the need for this.'),
('Is it mandatory to give PoA to my broker?', 'No. With the T-PIN authorization system (also called e-DIS), giving a PoA is no longer mandatory for selling your shares.'),
('What is an "e-DIS"?', 'e-DIS (electronic Delivery Instruction Slip) is the digital equivalent of a physical DIS. The T-PIN system is a form of e-DIS authorization.'),
('What is pledging of securities?', 'Pledging is when you use the securities in your Demat account as collateral (security) to get a loan from a lender (like a bank) or to get a margin from your stockbroker.'),
('How do I pledge my shares?', 'You can initiate a pledge request through your broker''s portal. The request is then sent to NSDL''s system, and you must confirm it with an OTP.'),
('What is the difference between pledging and hypothecation?', 'Pledging is used for loans, and the lender gets possession of the assets. Hypothecation is also for loans (like a car loan), but the borrower retains possession. In the stock market, the terms are often used for getting a margin from your broker.'),

-- PAN, Aadhaar & KYC (86-95)
('Is a PAN card mandatory for a Demat account?', 'Yes, a valid PAN card is mandatory for all Demat account holders (except for certain specific exemptions).'),
('What if I lose my PAN card?', 'You must apply for a duplicate PAN card. You cannot operate your Demat account without a valid PAN.'),
('Is it mandatory to link my PAN with Aadhaar?', 'Yes, as per government rules, it is mandatory to link your PAN with your Aadhaar number. Failure to do so can make your PAN inoperative.'),
('What happens if my PAN becomes inoperative?', 'If your PAN is inoperative, you will not be able to open a new Demat account, and your existing account operations (like KYC) may be restricted. You also cannot trade or receive dividends.'),
('How does PAN-Aadhaar linking affect my Demat account?', 'SEBI mandates that all Demat accounts must be linked to a valid, operative PAN. If your PAN is not linked to Aadhaar, your DP may freeze your account for all transactions.'),
('What is "KYC KRA"?', 'KRA (KYC Registration Agency) is an agency that maintains the KYC records of investors in one central place. NSDL has its own KRA called "NDML KRA".'),
('What is the benefit of a KRA?', 'The benefit is that you only need to do your KYC once. When you go to another broker or mutual fund, they can fetch your KYC details from the KRA, making the process faster (this is called "c-KYC").'),
('How do I check my KYC status?', 'You can check your KYC status online on the websites of any KRA (like CVL KRA, NDML KRA, etc.) using your PAN number.'),
('My KYC status shows "Pending". What does it mean?', 'It means your documents have been submitted but are still under verification by the KRA or your DP. You should contact your DP.'),
('My KYC is "on-hold". What should I do?', 'This means there is a mismatch or an issue with your documents. Contact your DP immediately to resolve it.'),

-- Other Investments (96-100)
('Can I hold mutual funds in my NSDL Demat account?', 'Yes, you can hold your mutual fund units in your Demat account, just like shares. This is called holding MFs in "Demat form".'),
('What are the advantages of holding MFs in Demat form?', 'The main advantage is a single, consolidated statement (CAS) for all your investments (shares, bonds, MFs). Nomination also becomes centralized.'),
('What are the disadvantages of holding MFs in Demat form?', 'Disadvantages can include transaction charges from the DP, and not all mutual fund platforms support Demat transactions. It can sometimes be less flexible than holding them in "folio" form.'),
('Can I hold government bonds (G-Secs) in my Demat account?', 'Yes, you can hold Government Securities, Treasury Bills (T-Bills), and Sovereign Gold Bonds (SGBs) in your NSDL Demat account.'),
('How do I buy bonds in my Demat account?', 'You can buy bonds through your stockbroker''s platform, just like shares, or apply for them during an issue (like an SGB issue).'),

-- Grievance Redressal (101-105)
('I have a complaint against my DP. What should I do?', 'First, you should raise the complaint with the DP itself through their official grievance channel. They must resolve it in a specific timeframe.'),
('My DP is not resolving my complaint. What is the next step?', 'If your DP does not resolve your complaint, you can escalate it to the depository (NSDL).'),
('How do I file a grievance with NSDL?', 'NSDL has an online grievance portal. You can submit your complaint directly on the NSDL website (nsdl.co.in).'),
('What is NSDL''s "Grievance Redressal Committee" (GRC)?', 'If your complaint is still not resolved, you can refer the case to the GRC. The GRC is an independent committee that will hear the case from both you and the DP.'),
('Can I complain to SEBI directly?', 'Yes, you can also file a complaint with SEBI through their SCORES (SEBI Complaints Redressal System) portal. Usually, you should first approach your DP and then the depository (NSDL).'),

-- NSDL Mobile App & Other Services (106-110)
('Does NSDL have a mobile app?', 'Yes, NSDL has an official mobile app ("NSDL" or "NSDL Speed-e") which allows you to view your Demat holdings, transactions, and portfolio value on your smartphone.'),
('Can I see my CDSL holdings in the NSDL app?', 'No. The NSDL app will only show holdings and accounts that are with NSDL. You would need the CDSL app for CDSL accounts.'),
('What is NSDL e-Gov?', 'NSDL e-Governance Infrastructure Limited (NSDL e-Gov) is a separate company that was spun off from NSDL. It handles many government projects like PAN card issuance and the National Pension System (NPS).'),
('Is my NPS account related to my NSDL Demat account?', 'They are separate. NSDL e-Gov (now Protean) acts as the Central Recordkeeping Agency (CRA) for the National Pension System (NPS). While they are related entities, your NPS account is distinct from your Demat account.'),
('What is "Demat Gateway"?', 'NSDL Demat Gateway is an interface that allows investors to access and operate their Demat accounts through various platforms, including their DP''s portal or other fintech apps.'),

-- Account Security (111-120)
('How do I keep my NSDL Demat account safe?', 'Never share your T-PIN, password, or OTP with anyone. Regularly check your CAS and holding statements. Use a strong password for your trading account.'),
('I received an SMS from NSDL about a transaction I did not do. What should I do?', 'Contact your DP (broker) immediately. You can also use the IDeAS or SPEED-e facility to check your account or even freeze it if you have that access.'),
('What is "phishing" in relation to Demat accounts?', 'Phishing is when fraudsters send fake emails (pretending to be from NSDL or your broker) to trick you into giving away your login details. Never click suspicious links.'),
('Does NSDL send SMS alerts?', 'Yes, NSDL sends SMS/email alerts for all transactions (debits) in your Demat account. This is a key security feature. You should ensure your mobile number is updated.'),
('What is a "Trusted Account" in SPEED-e?', 'When using SPEED-e, you can add certain Demat accounts as "Trusted Accounts." Transfers to these accounts (like your own other Demat account) can be done more easily, without a one-time password.'),
('What is two-factor authentication (2FA)?', '2FA is a security measure that requires two forms of identification to log in (e.g., your password and an OTP sent to your phone). All trading and Demat platforms must use 2FA.'),
('What if my DIS booklet is lost or stolen?', 'You must inform your DP immediately, in writing, to stop all transactions from that booklet. It is like losing a cheque book.'),
('How do I update my mobile number or email ID?', 'You must submit a signed request form to your DP. This cannot be done online easily to prevent fraud. It may require in-person verification.'),
('What is a "Beneficiary Account"?', 'This is just another name for your Demat account. You are the "Beneficiary Owner" (BO) of the securities in the account.'),
('What is an "ISIN" in the context of NSDL?', 'ISIN (International Securities Identification Number) is the unique 12-digit code for a security. NSDL uses this code to identify every stock, bond, or mutual fund unit in your account.');




-- Make sure you are using your database
USE faq_db;

INSERT INTO faq_item (question, response) 
VALUES 

-- NSDL e-Gov (Protean) vs. NSDL Depository Confusion (1-15)
('Is NSDL the same as NSDL e-Gov?', 'No, they are separate companies. NSDL is the Depository (for shares, bonds). NSDL e-Gov (now Protean eGov Technologies) is a different company that handles services like PAN cards, NPS, and TIN.'),
('Is NSDL the same as Protean?', 'NSDL e-Gov (the company that handles PAN and NPS) has been renamed to Protean eGov Technologies Ltd. NSDL (the Depository for shares) remains NSDL.'),
('I applied for a PAN card on the NSDL site, where is it?', 'You likely applied through NSDL e-Gov (now Protean). You can track your PAN status on the Protean TIN website (tin-nsdl.com). This chatbot is for NSDL Demat accounts.'),
('How to check my PAN application status?', 'You can check your PAN status on the NSDL TIN website (now Protean) using your 15-digit acknowledgement number. This service is not related to your Demat account.'),
('How to link my PAN with Aadhaar on the NSDL site?', 'PAN-Aadhaar linking is done on the official Income Tax e-Filing portal, not the NSDL Demat website. This is a mandatory government requirement.'),
('This chatbot is for Demat, where do I go for PAN card queries?', 'For all PAN-related queries (new application, correction, status), you must visit the website of NSDL e-Gov (now Protean) at tin-nsdl.com or the UTIITSL portal.'),
('Is my NPS account part of my NSDL Demat account?', 'No. Your NPS (National Pension System) account is separate. The Central Recordkeeping Agency (CRA) for NPS is often NSDL e-Gov (Protean), which is a different entity from NSDL Depository.'),
('What is a PRAN?', 'PRAN stands for Permanent Retirement Account Number. It is your unique ID for the National Pension System (NPS). It is not related to your Demat account.'),
('How to check my NPS statement?', 'You can check your NPS statement by logging into the NPS portal managed by your CRA (like NSDL e-Gov/Protean) using your PRAN.'),
('I have a complaint about my PAN card, who do I contact?', 'You should contact the service provider you used: NSDL e-Gov (Protean) or UTIITSL. You can also raise a grievance on the Income Tax department''s portal.'),
('I have a complaint about my NPS, who do I contact?', 'You should first contact your Point of Presence (POP). If unresolved, you can raise a grievance through the NPS CRA portal (NSDL e-Gov/Protean).'),
('Does my Demat account show my NPS holdings?', 'No. Your Demat account (and your CAS) only shows securities like stocks, bonds, and mutual funds. Your NPS holdings are separate and are shown in your NPS statement.'),
('What is the NSDL PAN card website?', 'The official website for PAN services previously managed by NSDL e-Gov is now at protean-tinpan.com.'),
('How to download my e-PAN card from NSDL?', 'You can download your e-PAN from the NSDL e-Gov (Protean) website using your acknowledgement number or PAN and Aadhaar details.'),
('What is TIN-NSDL?', 'TIN (Tax Information Network) was a service managed by NSDL e-Gov (now Protean) on behalf of the Income Tax Department to handle PAN applications, TDS returns, etc.'),

-- T-PIN and Authorization Issues (16-30)
('My T-PIN is not coming / T-PIN not received', 'T-PIN is sent by the depository (NSDL/CDSL) to your registered mobile number and email. If you are not receiving it, please check your spam folder and verify that your latest mobile/email is updated with your DP (broker).'),
('Why do I need a T-PIN every time I sell?', 'You may not need a new T-PIN. Once you authorize your shares using a T-PIN and OTP, the authorization can be valid for up to 90 days (this is called e-DIS). Check your broker''s settings.'),
('How long is my T-PIN valid for?', 'The T-PIN itself is valid for 90 days. The OTP you use with it is valid for a short time (e.g., 10 minutes). The authorization you give for a stock is valid for 1 day or until you sell.'),
('I forgot my T-PIN, how do I reset it?', 'You can generate a new T-PIN from your broker''s trading platform. Look for a button like "Generate T-PIN" or "Authorize" on the holdings page. NSDL will send a new one to you.'),
('T-PIN generation is taking too long', 'This can sometimes happen due to high traffic on the depository''s servers. Please try again after a few minutes. This is not controlled by your broker.'),
('My T-PIN authorization failed, what do I do?', 'Please try generating a new T-PIN from your broker''s platform and attempt the authorization again. Ensure you are entering the correct OTP.'),
('What is DDPI?', 'DDPI (Demat Debit and Pledge Instruction) is a newer alternative to T-PIN/e-DIS. It''s a one-time instruction you can give your broker to authorize debiting shares, similar to the old PoA but more secure and limited.'),
('Is DDPI safer than T-PIN?', 'DDPI is more convenient as it avoids the daily T-PIN process. Both are secure. DDPI is an "opt-in" feature; T-PIN is the default if you don''t opt in.'),
('Why did my broker ask me to submit a DDPI?', 'Brokers encourage DDPI to provide a smoother selling experience. It replaces the need for T-PIN authorization every 90 days or for every sell-off.'),
('What is the difference between PoA and DDPI?', 'PoA (Power of Attorney) was a broad power. DDPI is limited *only* to debiting shares for trades you execute and for pledging. It is a more secure, SEBI-regulated framework.'),
('My broker is still using PoA, is that okay?', 'SEBI has phased out the old PoA for new accounts. Existing PoAs are still valid, but many brokers are moving all clients to the new DDPI or T-PIN/e-DIS system for better security.'),
('I got an NSDL OTP, what is it for?', 'You will receive an OTP from NSDL when you are: 1. Authorizing a T-PIN transaction. 2. Authorizing a pledge/unpledge request. 3. Registering for IDeAS/SPEED-e. 4. Adding a nominee online. Never share this OTP with anyone.'),
('My T-PIN is locked', 'This may happen after too many incorrect attempts. Please contact your Depository Participant (broker) for assistance or try the "Forgot T-PIN" process.'),
('Can I sell shares without a T-PIN or PoA?', 'No. SEBI mandates that all sell transactions must be authorized by the investor. You must use either T-PIN/e-DIS or have a valid PoA/DDPI with your broker.'),
('Where can I find my T-PIN?', 'The T-PIN is not stored anywhere. It is generated on demand. You must use the "Generate T-PIN" feature on your broker''s app or website. NSDL will then send it to your mobile/email.'),

-- Transmission (Death of Holder) - Deeper Dive (31-45)
('How to transfer shares after the death of the account holder?', 'The process depends on nomination. If a nominee is registered, the nominee must submit a Transmission Form, a notarized copy of the death certificate, and their KYC. If no nominee, the legal heirs must provide documents like a will, probate, or succession certificate.'),
('What is the process for transmission of shares if a nominee IS registered?', 'The nominee needs to submit the "Transmission Form," a notarized copy of the death certificate, and their own PAN and KYC documents to the deceased''s Depository Participant (DP).'),
('What is the process for transmission of shares if NO nominee is registered?', 'This is more complex. The legal heirs must submit the Transmission Form, notarized death certificate, and legal documents like a Succession Certificate, Probate of Will, or Letter of Administration. For small values, a "Letter of Indemnity" may be sufficient.'),
('My father passed away, how do I get his shares?', 'First, check if you are the nominee. If yes, contact his DP (broker) and submit the transmission form and death certificate. If not, you will need to provide legal heirship documents as guided by the DP.'),
('What is a "Succession Certificate" and why is it needed?', 'A Succession Certificate is a document issued by a court that identifies the legal heirs of a deceased person and gives them the authority to inherit assets. It is required when there is no nominee and the value of securities is high.'),
('How long does the transmission process take?', 'If a nominee is registered, it can take 2-4 weeks after submitting all correct documents. If there is no nominee, it can take several months as you first need to obtain the legal documents from the court.'),
('What happens in a joint account if one holder dies?', 'If the account is "Joint" or "Anyone or Survivor," the surviving holder(s) just need to submit a request (Form T1) and a notarized copy of the death certificate. The deceased holder''s name is deleted, and the shares remain with the surviving holders.'),
('How to claim shares if the nominee is a minor?', 'The guardian of the minor nominee (as named by the deceased holder) must submit the transmission documents on behalf of the minor. The shares will be transferred to a new Demat account opened in the name of the minor with the guardian.'),
('What is a "Letter of Indemnity" for transmission?', 'For small value holdings (e.g., under Rs. 5 Lakhs) without a nominee, some DPs may accept a "Letter of Indemnity" and an "Affidavit" from all legal heirs. This avoids the need for a costly Succession Certificate.'),
('Do all legal heirs need to sign for transmission?', 'If there is no nominee, yes. All legal heirs must either sign the Transmission Form or provide a "No Objection Certificate (NOC)" in favor of the one heir who is claiming the shares.'),
('What is an "Annexure F" for transmission?', 'Annexure F is a form for a "No Objection Certificate" (NOC) that other legal heirs sign, stating they have no objection to the securities being transmitted to a specific claimant (another legal heir).'),
('Do I need to open a new Demat account to receive transmitted shares?', 'Yes. The shares of the deceased cannot remain in their old account. The nominee or legal heir *must* have their own Demat account to which the shares will be transferred.'),
('The DP is asking for a notarized death certificate, is this required?', 'Yes. To prevent fraud, all DPs require a copy of the death certificate that is notarized by a Notary Public or attested by a Gazetted Officer.'),
('How to transfer shares if the deceased holder had a foreign address (NRI)?', 'The process is the same, but the documents (like the death certificate) may need to be apostilled (a form of international notarization) in the country where they were issued.'),
('Can I close the Demat account of a deceased person?', 'Yes, but only after all holdings have been transmitted out. The transmission process itself effectively leads to the closure of the deceased''s account as its balance becomes zero.'),

-- Grievances & Complaints - Deeper Dive (46-55)
('How do I file a complaint against my broker with NSDL?', 'First, you must file a written complaint with your broker (DP). If they don''t respond in 30 days or you are not satisfied, you can escalate it by filing a grievance on the NSDL website (nsdl.co.in) under "Grievances".'),
('What is the NSDL grievance redressal mechanism?', 'The process is: 1. Complain to your DP. 2. If unresolved, file a grievance with NSDL. 3. If still unresolved, you can apply for arbitration with the stock exchange or escalate to SEBI.'),
('What is SEBI SCORES?', 'SCORES (SEBI Complaints Redressal System) is the official online platform where you can file complaints against listed companies, stockbrokers, or other market intermediaries. You can use this if your DP or NSDL does not resolve your issue.'),
('How to track my complaint status on NSDL?', 'When you file a grievance on the NSDL portal, you will be given a reference number or token. You can use this number to track the status of your complaint on the same portal.'),
('What is the NSDL Investor Protection Fund?', 'The Investor Protection Fund (IPF) is maintained by stock exchanges (like NSE) to compensate investors in the rare event that a stockbroker defaults (goes bankrupt) and cannot return your funds or securities.'),
('Can I complain about high brokerage charges to NSDL?', 'No. NSDL and SEBI do not regulate brokerage charges, as they are determined by the agreement between you and your broker. You can only complain about unauthorized trades, non-settlement, or service deficiencies.'),
('What is the NSDL Investor Grievance Redressal Committee (GRC)?', 'The GRC is a committee that helps resolve disputes between investors and DPs. You can approach the GRC if you are not satisfied with the resolution provided by NSDL''s grievance cell.'),
('My broker went bankrupt, are my shares with NSDL safe?', 'Yes. This is the biggest benefit of a depository. Your shares are held with NSDL (the depository) in your name. The broker is just a DP (agent). If the broker defaults, your shares are 100% safe and can be transferred to a new broker.'),
('How to claim my shares if my broker closes down?', 'You can submit an application to NSDL with a new Demat account details (with a new broker). NSDL will verify and transfer your holdings from the old broker''s pool to your new account.'),
('What is the NSDL toll-free number for grievances?', 'NSDL has a dedicated helpline. You can find the latest numbers on the "Contact Us" or "Grievances" section of the nsdl.co.in website.'),

-- Platform Logins & Errors (IDeAS, SPEED-e) (56-70)
('I forgot my NSDL IDeAS password, how do I reset it?', 'Go to the IDeAS login page (eservices.nsdl.com) and click on "Forgot Password." You will need to enter your User ID, PAN, and BO ID to reset it.'),
('My NSDL IDeAS account is locked, what do I do?', 'An account is usually locked after multiple incorrect login attempts. You must use the "Forgot Password" link to reset it. This will unlock your account.'),
('What is my User ID for IDeAS?', 'You create your own User ID when you register for IDeAS. It is not your BO ID. If you have forgotten your User ID, you can use the "Forgot User ID" facility on the login page.'),
('How to register for IDeAS for the first time?', 'Go to the IDeAS login page (eservices.nsdl.com) and click on "Register" for Clients. You will need your BO ID (your 16-digit Demat number starting with IN) and your PAN.'),
('What is the difference between IDeAS and my broker''s portal?', 'Your broker''s portal shows your trading account, funds, and portfolio. IDeAS is a direct, read-only view of your holdings *at the depository (NSDL)*. It is a good way to cross-check your holdings for safety.'),
('I forgot my SPEED-e password', 'You must use the "Forgot Password" facility on the SPEED-e login page. The process is similar to IDeAS and requires your User ID and PAN.'),
('My SPEED-e account is locked, how to unlock it?', 'You can unlock it by resetting your password. Use the "Forgot Password" link on the SPEED-e login page.'),
('What is a smart card for SPEED-e?', 'This is a high-security option (mostly for corporate users) where your digital certificate is stored on a physical smart card. For most individual investors, the password-based or e-token-based login is sufficient.'),
('How to add a trusted account in SPEED-e?', 'A "Trusted Account" is a pre-authorized Demat account to which you can transfer shares without an OTP. You must add this by submitting a physical, signed form to your DP to register it.'),
('What is the NSDL mobile app?', 'NSDL has an official mobile app ("NSDL") that allows you to access the IDeAS facility, view your holdings, transaction statements, and portfolio value on your smartphone.'),
('Can I see my mutual funds in IDeAS?', 'Yes, if your mutual fund units are held in your NSDL Demat account (in "Demat form"), they will be visible in your IDeAS statement along with your shares.'),
('Why is my holding in IDeAS different from my broker''s app?', 'This can happen for two reasons: 1. Timing: You just bought shares, and they are in the "T+1" settlement process. They will show in IDeAS after settlement. 2. Pledging: If you pledged your shares for margin, they might not appear in your "free holdings."'),
('What is the ''Freeze'' facility in IDeAS?', 'This is a security feature. You can log in to IDeAS and "freeze" your Demat account (for debits). This makes it impossible for anyone (even your broker) to transfer shares out until you unfreeze it.'),
('How to freeze my Demat account using IDeAS?', 'Log in to IDeAS, go to the "Freeze" section, select "Freeze for Debit," and confirm. This is a good security step if you are traveling or not trading for a long time.'),
('How to unfreeze my account using IDeAS?', 'Log in to IDeAS, go to the "Freeze" section, and select "Unfreeze." The account will be available for debits again.'),

-- Dormant & Inactive Accounts (71-80)
('Why is my Demat account "dormant"?', 'Your account is marked "dormant" or "inactive" by your DP if there have been no transactions (like buying or selling) for a period of 12 or 24 months, as per SEBI rules.'),
('How to reactivate my dormant NSDL Demat account?', 'You must contact your Depository Participant (broker). You will need to submit a written "reactivation request" and likely complete your KYC (Know Your Customer) process again.'),
('What is the process to unfreeze a dormant account?', 'The process is to contact your DP, fill out a reactivation form, and provide fresh KYC documents (PAN, Aadhaar, address proof). This is to ensure your details are current.'),
('Do I need to do KYC again to reactivate my account?', 'Yes, almost all DPs will require you to complete your KYC again. This is a mandatory regulatory requirement to ensure they have your latest details.'),
('What is the charge for reactivating a dormant account?', 'Most DPs do not charge a fee for reactivation, but they may ask you to pay any pending Annual Maintenance Charges (AMC) for the dormant period.'),
('My broker is asking for re-IPV, what is that?', 'Re-IPV (In-Person Verification) is part of the KYC process. For reactivation, your DP must verify your identity. This is now easily done through a quick online video call (Video-IPV).'),
('Will I receive dividends if my account is dormant?', 'Yes. A dormant status only blocks *transactions* (debits/credits). You will continue to receive all corporate actions like dividends, bonus shares, and stock splits.'),
('Can I sell shares if my account is dormant?', 'No. You cannot debit (sell or transfer) any shares from a dormant account. You must reactivate it first.'),
('How to prevent my account from becoming dormant?', 'A single transaction (a buy or sell) within the 12 or 24-month period is enough to keep the account active. Holding shares (an "investment") is not a "transaction".'),
('What is the difference between a dormant account and a frozen account?', 'A "dormant" account is an automatic status due to inactivity. A "frozen" account is a specific action taken by your DP, NSDL, or SEBI due to a regulatory issue (like non-compliance with KYC or PAN-Aadhaar link) or a legal order.'),

-- Corporate Actions - Deeper Dive (81-95)
('What is an "Offer for Sale" (OFS) and how do I apply?', 'An OFS is when promoters of a listed company sell their shares to the public. You can bid for these shares through your trading account during the OFS window, just like placing a trade.'),
('What is a "buyback" and how do I participate?', 'A buyback is when a company offers to repurchase its own shares. If you own the shares, you can "tender" them in the buyYback offer through your broker''s portal. The company will buy them at a fixed price.'),
('What is the "tender offer" process for a buyback?', 'You must go to your broker''s "Corporate Actions" section, select the buyback, and enter the number of shares you want to tender. This must be done before the offer closes.'),
('I received "Rights Entitlements" (RE) in my Demat, what are they?', 'REs are temporary, tradable securities credited to your account during a "Rights Issue." They represent your *right* to buy new shares at a discount. You have three choices: 1. Apply for the rights, 2. Sell the REs on the stock exchange, or 3. Let them expire (they become worthless).'),
('How to sell my Rights Entitlements (REs)?', 'REs trade on the stock exchange for a short period under a separate ticker symbol. You can sell them just like any other stock through your trading platform.'),
('What happens if I don''t apply for or sell my Rights Entitlements?', 'If you do nothing, your Rights Entitlements (REs) will expire and will be removed from your Demat account. Their value will become zero, and you will lose the potential profit.'),
('When will IPO shares be credited to my NSDL account?', 'If you are allotted shares in an IPO, they are typically credited to your NSDL Demat account on the day *before* the stock is listed on the exchange.'),
('What is a "merger" and what happens to my shares?', 'In a merger, one company absorbs another. If you hold shares of the company being absorbed, you will receive shares of the acquiring company in a pre-decided ratio. The old shares will be debited, and new shares credited.'),
('What is a "demerger" and will I get shares of the new company?', 'In a demerger, a company spins off one of its divisions into a new, separate company. As a shareholder of the original company, you will be given shares of the new company, free of cost.'),
('What is "delisting" of shares?', 'Delisting is when a stock is removed from the stock exchange. If this happens, you can no longer sell your shares easily on the market. The company usually makes a "buyback" offer to investors.'),
('What happens to my shares if a company is delisted?', 'You will still own them (they will remain in your Demat account as "unlisted securities"), but they are not tradable. Your only exit is to sell them back to the company (promoter) during the delisting offer or in an off-market sale.'),
('What is a "record date" for a corporate action?', 'The record date is the cut-off date set by a company. All investors who have the shares in their Demat account on this date are eligible for the corporate action (e.g., dividend, bonus).'),
('What is an "ex-date" for a corporate action?', 'The ex-date is one business day *before* the record date. Due to the T+1 settlement cycle, you must buy a share *before* its ex-date to receive the benefit.'),
('I bought a share on the ex-date, will I get the dividend?', 'No. You must own the share *before* the ex-date. If you buy on or after the ex-date, the seller of the share will receive the dividend, not you.'),
('How to check my NSDL dividend status online?', 'NSDL has a service called "Dividend Information" on the IDeAS portal. You can log in and check the status of dividends paid by companies.'),

-- Other Investments (Bonds, SGBs, G-Secs) (96-110)
('What is a Sovereign Gold Bond (SGB)?', 'SGBs are government securities denominated in grams of gold. They are an alternative to holding physical gold. They are issued by the RBI and held in your Demat account.'),
('How to buy SGBs in my Demat account?', 'You can either apply for a new SGB issue (tranche) through your broker or bank, or you can buy existing SGBs from the stock exchange like a normal share.'),
('When will I get interest on my SGBs?', 'Interest on SGBs is paid semi-annually (twice a year) at a fixed rate (currently 2.5% p.a.). This interest is directly credited to your bank account linked to your Demat.'),
('How is SGB interest paid?', 'The interest is paid in cash (direct bank credit) and is taxable. It is *not* paid in gold.'),
('Can I sell my SGBs on the stock exchange?', 'Yes, SGBs are listed on the NSE and BSE after a few months of issue. You can sell them just like a stock, but liquidity (number of buyers) may be low.'),
('What is the "redemption" of SGBs?', 'SGBs have a maturity period of 8 years. Upon maturity, the RBI will redeem them, and you will receive the market value of the gold at that time, tax-free. This amount is credited to your bank account.'),
('What is a Government Security (G-Sec)?', 'A G-Sec is a bond issued by the Government of India. They are considered the safest form of investment. They include T-Bills (Treasury Bills) and longer-term bonds.'),
('How to buy G-Secs or T-Bills (Treasury Bills)?', 'You can invest in G-Secs and T-Bills through the "RBI Retail Direct" scheme or through your stockbroker, who will bid for them on your behalf.'),
('What is the "Non-Competitive Bidding" for G-Secs?', 'This is a facility that allows small retail investors to participate in G-Sec auctions without having to quote a specific price. You are allotted the bonds at the average price of the auction.'),
('Can I hold corporate bonds in my Demat account?', 'Yes. Just like shares, you can buy and hold corporate bonds and debentures in your NSDL Demat account.'),
('What is "interest payment" on a bond?', 'This is the "coupon" payment. Most bonds pay a fixed interest amount, usually semi-annually, which is credited to your bank account.'),
('What is "maturity" of a bond?', 'This is the date when the bond''s term ends. On this date, the issuer (company or government) pays you back your principal (the face value) of the bond.'),
('How to check my SGB holdings in IDeAS?', 'Yes, SGBs are held in your Demat account just like shares. They will appear in your NSDL IDeAS statement with their unique ISIN.'),
('Are SGBs tax-free?', 'The interest received on SGBs is taxable. However, the capital gains (profit) you make *if you hold them till maturity (8 years)* is completely tax-free.'),
('What is the ISIN for a Sovereign Gold Bond?', 'Each SGB issue (tranche) has its own unique 12-digit ISIN. For example, "IN0020180011" is an ISIN for a specific SGB tranche.'),

-- Fraud, Security & Miscellaneous (111-125)
('I got an SMS from NSDL about a debit I didn''t make. What do I do?', 'Contact your broker (DP) *immediately*. This is a critical alert. Log in to your IDeAS account to check your holdings and freeze your account if you suspect fraud.'),
('How to identify a fake email from NSDL?', 'NSDL will never ask for your password, T-PIN, or OTP. Be suspicious of emails with spelling mistakes, urgent warnings, or links to unknown websites. The official NSDL domain is nsdl.co.in.'),
('Will NSDL ever ask for my password or T-PIN?', 'NO. NEVER. NSDL, SEBI, or your broker will never call or email you asking for your password, OTP, or T-PIN. Anyone who does is a fraudster.'),
('How to report a fraud in my Demat account?', '1. Immediately inform your broker (DP). 2. File a formal complaint with NSDL. 3. File a complaint with the stock exchange (NSE/BSE). 4. Report the incident to the Cyber Crime police.'),
('What is two-factor authentication (2FA) for my Demat?', '2FA is a mandatory security measure. It means you need two things to log in: 1. Your password (something you know), and 2. An OTP or PIN (something you have). All Demat and trading accounts must use 2FA.'),
('What is "e-CAS"?', 'e-CAS is the electronic Consolidated Account Statement. It is the password-protected PDF of your CAS that is sent to your registered email address every month.'),
('How to opt-out of physical account statements?', 'You can log in to your DP''s portal and select the option for "e-Statements" or "Go Green." This will stop physical statements and send everything to your email.'),
('How to find the ISIN for a stock?', 'You can find the ISIN on the NSE or BSE website. Search for the stock, and it will be listed in the security information details.'),
('What is a "DP ID"?', 'A DP ID is the unique identification number for a Depository Participant (broker). For NSDL, it is an 8-character ID starting with "IN" (e.g., "IN300000"). Your 16-digit Demat number is a combination of your DP ID and your 8-digit Client ID.'),
('What is the NSDL toll-free number?', 'NSDL provides helpline numbers for investors. Please check the "Contact Us" section of the nsdl.co.in website for the most current numbers.'),
('What are the NSDL office timings?', 'NSDL office timings are typically regular business hours (e.g., 9:00 AM to 6:00 PM, Monday to Friday). Investor helplines may have specific hours.'),
('How to get my transaction statement for the last 5 years?', 'You can get this from your DP (broker). They can provide you with a detailed transaction statement. The NSDL IDeAS portal also allows you to view or download statements for a specific period.'),
('What is a "Statement of Transaction"?', 'This is a detailed list of all debits and credits (all transactions) in your Demat account. It is different from a "Holding Statement," which only shows your current holdings.'),
('How to pledge my shares for a loan (not margin)?', 'You can approach a bank or NBFC that accepts shares as collateral. You will provide your Demat details, and they will initiate a pledge request, which you must then approve using an OTP from NSDL.'),
('What is the "market value" shown in IDeAS?', 'IDeAS shows an estimated market value of your holdings based on the previous day''s closing price on the stock exchange. It is for information purposes only.'),

-- Joint Accounts - Deeper Dive (126-135)
('How does a joint Demat account work?', 'A joint account can have up to three holders. All corporate actions (dividends, etc.) are paid to the bank account of the *first* holder. All communications are sent to the first holder.'),
('Who is the first holder in a joint account?', 'The first holder is the primary owner of the account. Their PAN is used for tax purposes (capital gains), and their bank account is linked for payments.'),
('Are all joint holders required to sign for selling shares?', 'This depends on the "mode of operation." If it is "Jointly," all holders must sign. If it is "Anyone or Survivor" (which is rare for Demat), the first holder can operate it. For selling (debiting), most DPs require signatures from all holders.'),
('What is "Anyone or Survivor" vs "Jointly" operation?', '"Anyone or Survivor" is common for bank accounts, allowing any holder to transact. "Jointly" is standard for Demat accounts, meaning all holders must authorize a debit (sell/transfer).'),
('How to remove a joint holder''s name from a Demat account?', 'You must submit a "Account Modification Form" (Form T2) signed by all remaining holders, along with a notarized copy of the death certificate (if the holder is deceased) or a request signed by all holders (if removing for other reasons).'),
('How to add a joint holder to an existing Demat account?', 'You cannot add a new joint holder to an existing Demat account. You must open a *new* joint Demat account with the desired holders and then transfer the shares to it.'),
('Can an NRI be a joint holder in a resident Demat account?', 'No. An NRI and a Resident Indian cannot be joint holders in the *same* Demat account due to FEMA regulations. They must have separate accounts.'),
('How to change the order of holders in a joint account?', 'You cannot change the order (e.g., make the second holder the first holder). You must open a *new* Demat account with the correct order and transfer the shares.'),
('What happens to a joint account if the first holder dies?', 'The shares are transmitted to the surviving joint holders. The second holder becomes the new first holder. They must submit a transmission request and the first holder''s death certificate.'),
('Can we have a nominee in a joint Demat account?', 'Yes, you can. However, the nominee''s right only comes into effect after the death of *all* joint holders.'),

-- NRI Demat Accounts - Deeper Dive (136-150)
('What is an NRI Demat account?', 'It is a Demat account for a Non-Resident Indian (NRI) to hold and trade Indian securities. It must be linked to an NRE or NRO bank account.'),
('What is the difference between a PIS and a non-PIS account?', 'A PIS (Portfolio Investment Scheme) account is a type of NRI account that requires RBI permission and is used for trading shares on a repatriable basis (money can be taken abroad). A non-PIS account is for non-repatriable investments.'),
('How to convert my resident Demat account to an NRI account?', 'You cannot "convert" it. You must open a *new* NRI Demat account (PIS or non-PIS) and then transfer your shares from your resident account to the new NRI account. You must close the resident account.'),
('Can I continue using my resident Demat account after becoming an NRI?', 'No. As per FEMA rules, you must inform your DP (broker) of your change in status from Resident to NRI. You must open a new NRO Demat account and transfer your existing shares to it.'),
('What is a Repatriable vs Non-Repatriable Demat account?', 'A "Repatriable" account (linked to an NRE bank account) allows you to take both the principal investment and the profits abroad. A "Non-Repatriable" account (linked to an NRO bank account) means you can take the profits abroad, but the principal must stay in India.'),
('What is an NRO bank account?', 'An NRO (Non-Resident Ordinary) account is a bank account for NRIs to manage their income earned in India (like rent, dividends). Investments from this account are non-repatriable.'),
('What is an NRE bank account?', 'An NRE (Non-Resident External) account is a bank account for NRIs to park their foreign earnings in India. Both the principal and interest are fully repatriable.'),
('Can an NRI nominate someone in their Demat account?', 'Yes, an NRI can nominate anyone (resident Indian or another NRI) in their Demat account, following the standard nomination rules.'),
('What is FEMA in the context of an NRI Demat account?', 'FEMA (Foreign Exchange Management Act) is the law that governs all foreign exchange transactions, including NRI investments. Your NRI Demat account must be compliant with FEMA rules.'),
('Can I trade F&O (Futures & Options) from my NRI account?', 'NRIs are generally not allowed to trade in F&O. They can trade in equity delivery and equity futures/options only to hedge their portfolio, with specific permissions.'),
('How are dividends for an NRI taxed?', 'Dividends are taxed at source (TDS) at the applicable rate (e.g., 20% or as per the DTAA) before being credited to the NRI''s bank account.'),
('What is a DTAA?', 'DTAA (Double Taxation Avoidance Agreement) is a treaty between India and another country to prevent NRIs from being taxed on the same income in both countries. NRIs can claim DTAA benefits to get a lower TDS rate.'),
('How to claim DTAA benefits on my dividends?', 'You must submit a valid TRC (Tax Residency Certificate) from your country of residence, along in with other declarations (like Form 10F), to your DP or the company''s RTA.'),
('Can an NRI invest in mutual funds?', 'Yes, NRIs can invest in Indian mutual funds, subject to FEMA rules and any restrictions by the mutual fund house (some may not accept US/Canada-based investors).'),
('What happens to my Demat account if I move back to India (become resident)?', 'You must inform your DP of your change in status. You will need to close your NRI Demat account(s) and open a new resident Demat account, transferring all your shares to it.');