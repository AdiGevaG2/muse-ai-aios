# Core Payoneer business and MV use: Slack notes from an internal colleague

Received 2026-12-02, pasted by the PM. Slack messages, 7:42 to 7:58 PM; message date and author name not given. Raw text below, unedited.

---

Payoneer Inc is basically a balance that allows pay-ins (an account holder can receive money from the businesses they are working with through bank transfers, credit card payments, deposits from freelance platforms) and pay-outs (account holder can send money to other account holders or withdraw to their local bank)
[7:42 PM]they are using MV for checking account holders that are eligible to receive money from credit cards - because Payoneer acts as a Merchant of Record
[7:44 PM]when someone signs for the account, their eligibility for this pay-in method is assessed (it’s considered a risky product, so not everyone would qualify), and if they are eligible, they will send us their data so we will return the risk
[7:46 PM]these are not necessarily merchants as we understand them, these are businesses. the payment comes from a form on payoneer website where payee can enter the details of account holder and their credit card details, and it’s up to payoneer to try to verify that the business is not getting these payments for something illegal
[7:47 PM]because payoneer AHs are not really merchant that are selling goods and services through their websites, but businesses that are doing businesses with other businesses, they might not have a website at all or have a “business card” website and so on
[7:50 PM]therefore, the problems payoneer was facing with our classification: 1. they have a lot of socials that are submitted as URLs, and we have nothing to do with them 2. they are API-based and they don’t see evidence very well and they don’t like false-positives 3. a lot of their account holders are processing illegal things through unreported sites and we are not catching it
[7:54 PM]the problems we have faced with payoneer: 1. they are processing through us a very small portion of their signups (up to 15% if I’m not mistaken), but we can’t seem to find a way to expand, because every time we talk about being part of onboarding, they want a sub-second response time 2. noone truly owns our merchant classification on their side, for a very long time we could not find 1 person over there who would know how our API is integrated (don’t know if this has changed)
[7:56 PM]btw, they don’t think in MCCs (because they are not exposing their “merchant” portfolio to card brands, they are a merchant of record themselves), they think of it as Line of Business verification, they have their own codes and anything we are offering in this regard will need to be mapped to their codes
[7:57 PM]they have high risk MCC as a content violation
[7:58 PM]also, I’m not sure if they are using WebID, and FSD, but it could be useful to them. Graph they have, but they might not understand well how it works and they might be using outcomes wrongly
[7:58 PM]ask me questions, please, if something is unclear :slightly_smiling_face:
