<p><strong>TL;DR:</strong></p>
<p>The Home page opens on the client's work for the day: summary cards, a ranked list of merchants to review first, and monthly outcomes. Each summary card and each outcome segment opens the Merchants page filtered to the merchants behind the number.</p>
<h2>Definitions</h2>
<ul><li><p><strong>Needs action</strong>: a merchant in the To Review or Under Review status.</p></li><li><p><strong>Assigned to you</strong>: a merchant whose assignee is the signed-in user.</p></li><li><p><strong>Needs your reply</strong>: a dispute where G2 Support has replied and is waiting for the client's reply.</p></li><li><p><strong>Quick Review</strong>: a merchant in Needs action, assigned to the user or unassigned, with a Risk Level of No Risk or Low.</p></li></ul>
<h2>Problem and Goal</h2>
<p><strong>Problem:</strong> Atlas has no Home page. Users start on the Merchants list, sorted with To Review merchants and Critical risk first. Users need to see what to act on next, not only a list of merchants.</p>
<p><strong>Goal:</strong> Give each user a Home page where each summary card and outcome segment opens the matching merchant list in one click.</p>
<p><strong>Why we need it:</strong> Atlas should lead users to their next action, not report what happened. Users need to see which merchants to review first and which are quick to clear.</p>
<p><strong>Value for the client:</strong> The user lands on their own queue, ranked by risk, and opens each card as a filtered merchant list in one click.</p>
<h2>Key Requirements</h2>
<ol><li><p>Home shows the portfolio, the time of the data, the services running, and Add Merchants for users who can add merchants.</p></li><li><p>Each summary card opens the Merchants page filtered to the merchants it counts, using three new filters where needed: Dispute, Findings and Date Added.</p></li><li><p>A Quick Review card replaces Snoozes Ending in 7 Days and opens the No Risk and Low merchants.</p></li><li><p>A Review First list ranks up to 30 merchants and lets the user start a review or claim a merchant.</p></li><li><p>Each segment of Merchant Outcomes by Month opens the Merchants page for that month and outcome.</p></li></ol>
<h2>Prototype</h2>
<p><a href="https://claude.ai/artifact/GjV8bEWLBSaDoWSL32vu3c">Open prototype</a></p>
<h2>Feature Behavior</h2>
<h3>Prerequisites</h3>
<ul><li><p>The user is signed in and a portfolio is selected.</p></li><li><p>The Merchants page can filter by Assignee (including No Assignee), status and Risk Level.</p></li></ul>
<h3>Requirements</h3>
<figure data-type="media-single" data-layout="align-start" data-width="700" data-width-type="pixel"><div data-type="media" data-media-type="file" data-id="7d29e8fb-fee8-47d9-8d26-4eb8b4050e7f" data-collection="contentId-4514349067" data-alt="Home page" data-width="1440" data-height="950"></div></figure>
<ul><li><p>Part 1, Page header: portfolio, data time, services, and adding merchants.</p></li><li><p>Part 2, Summary cards: the cards shown and the filter each one applies.</p></li><li><p>Part 3, Review First: the ranked list, its actions, and its links.</p></li><li><p>Part 4, Merchant Outcomes by Month: the monthly chart and the filter each segment applies.</p></li><li><p>Part 5, New Merchants page filters: the filters Home needs that the Merchants page does not have.</p></li></ul>
<h4>Part 1: Page header</h4>
<p style="margin-left: 30px"><strong>1.1 Portfolio and data time</strong></p>
<p style="margin-left: 30px">1. Atlas shows the title "Home".</p>
<p style="margin-left: 30px">2. Under the title, Atlas shows the portfolio name, then "As of HH:MM today".</p>
<p style="margin-left: 30px"><strong>1.2 Services and cadences</strong></p>
<p style="margin-left: 30px">1. Under the title, Atlas shows a link with the number of services in the portfolio, for example "3 services".</p>
<p style="margin-left: 30px">2. If a Monitoring scan is scheduled, the link also shows the next scan date, the earliest across all Monitoring cadences.</p>
<p style="margin-left: 30px">3. Clicking the link opens a "Services and Cadences" panel.</p>
<figure data-type="media-single" data-layout="align-start" data-width="416" data-width-type="pixel"><div data-type="media" data-media-type="file" data-id="0d7d9de1-2090-499e-a743-f7b2bb6c517e" data-collection="contentId-4514349067" data-alt="Services and Cadences panel" data-width="521" data-height="259"></div></figure>
<p style="margin-left: 30px">4. The panel lists Onboarding with the label "Once, when a merchant is added", unless Onboarding is off.</p>
<p style="margin-left: 30px">5. The panel lists one block per Monitoring cadence, titled "Monitoring · [cadence]", with its next scan date.</p>
<p style="margin-left: 30px">6. If a cadence has no merchants, its block shows "No merchants in Monitoring".</p>
<p style="margin-left: 30px">7. Each block lists the services it runs.</p>
<p style="margin-left: 30px">8. Clicking Close closes the panel.</p>
<p style="margin-left: 30px"><strong>1.3 Add Merchants</strong></p>
<p style="margin-left: 30px">1. If the user can add merchants, Atlas shows an Add Merchants button at the right of the header.</p>
<p style="margin-left: 30px">2. Clicking it opens a menu with "Add single merchant" and "Add in bulk".</p>
<p style="margin-left: 30px">3. "Add in bulk" is disabled.</p>
<p style="margin-left: 30px">4. Clicking "Add single merchant" opens the add merchant flow.</p>
<p style="margin-left: 30px">5. If the user cannot add merchants, the button is not shown.</p>
<p style="margin-left: 30px"><strong>Permissions</strong></p>
<p style="margin-left: 30px">• Add Merchants (1.3) is shown only to users who can add merchants.</p>
<h4>Part 2: Summary cards</h4>
<p style="margin-left: 30px"><strong>2.1 Card layout</strong></p>
<p style="margin-left: 30px">1. Each card shows a label and a number. Hovering a card shows a tooltip titled with the card label. The tooltip texts are in 2.4.</p>
<p style="margin-left: 30px">2. Clicking a card, or the number on it, opens the Merchants page with the filters in 2.2 applied.</p>
<p style="margin-left: 30px">3. If at least one merchant in Needs action is assigned to the user, Atlas shows five cards in this order: Assigned to You, Disputes With Reply, Quick Review, Critical in Portfolio, Needs Action.</p>
<figure data-type="media-single" data-layout="align-start" data-width="730" data-width-type="pixel"><div data-type="media" data-media-type="file" data-id="4a124ea0-285a-40dc-b4f5-6cc696b44b4b" data-collection="contentId-4514349067" data-alt="Home header and summary cards" data-width="1477" data-height="181"></div></figure>
<p style="margin-left: 30px">4. If no merchant in Needs action is assigned to the user, Atlas shows four cards in this order: Unassigned, Quick Review, Critical in Portfolio, Needs Action. Quick Review then counts unassigned merchants only.</p>
<p style="margin-left: 30px">5. Every card counts only merchants assigned to the user or unassigned. Merchants assigned to another user are not counted. Assigned to You and Unassigned keep their own scope.</p>
<div data-type="panel-note"><p><span data-type="mention" data-user-id="6217e55f6a5742006a561199">@Dana Fridman</span> <strong>Not in the prototype:</strong> change the Disputes With Reply, Critical in Portfolio and Needs Action counts, tooltips and clicks to merchants assigned to the user or unassigned, and add Quick Review to the four-card layout (2.1.4).</p></div>
<p style="margin-left: 30px"><strong>2.2 Card filters</strong></p>
<p style="margin-left: 30px">1. Assigned to You: the number of merchants assigned to the user in Needs action. Clicking filters the list to Assignee = the user and Needs action.</p>
<p style="margin-left: 30px">2. Assigned to You also shows the number of those merchants with a Critical Risk Level, in red, next to the total. It is shown only when above 0. Clicking it filters the list to the same filters plus Risk Level = Critical.</p>
<p style="margin-left: 30px">3. Disputes With Reply: the number of merchants, assigned to the user or unassigned, with a dispute in Needs your reply, in any status. Clicking filters the list to Assignee = the user and No Assignee, and Dispute: Needs your reply.</p>
<p style="margin-left: 30px">4. Quick Review: see 2.3.</p>
<p style="margin-left: 30px">5. Critical in Portfolio: the number of merchants, assigned to the user or unassigned, with a Critical Risk Level, shown in red. Clicking filters the list to Assignee = the user and No Assignee, and Risk Level = Critical. No status filter is applied.</p>
<p style="margin-left: 30px">6. Needs Action: the number of merchants in Needs action, assigned to the user or unassigned. Clicking filters the list to Assignee = the user and No Assignee, and Needs action.</p>
<p style="margin-left: 30px">7. Unassigned: the number of merchants in Needs action with no assignee. Clicking filters the list to Assignee = No Assignee and Needs action.</p>
<p style="margin-left: 30px"><strong>2.3 Quick Review card</strong></p>
<p style="margin-left: 30px">1. The card label is "Quick Review".</p>
<p style="margin-left: 30px">2. Next to the label, the card shows an approximate time sign of "~5 min".</p>
<p style="margin-left: 30px">3. The card number is the count of Quick Review merchants: in Needs action, assigned to the user or unassigned, with a Risk Level of No Risk or Low.</p>
<p style="margin-left: 30px">4. Hovering the card shows the tooltip "Assigned to you or unassigned, in To Review or Under Review, with No Risk or Low Risk Level. Click to open them."</p>
<p style="margin-left: 30px">5. Clicking the card opens the Merchants page filtered to Assignee = the user and No Assignee, Needs action, and Risk Level = No Risk and Low.</p>
<p style="margin-left: 30px">6. The Merchants page shows the Risk Level filter with both values selected.</p>
<figure data-type="media-single" data-layout="align-start" data-width="730" data-width-type="pixel"><div data-type="media" data-media-type="file" data-id="fa2409a0-672a-4eb2-8824-a8a0a51e9a14" data-collection="contentId-4514349067" data-alt="Merchants page after clicking Quick Review" data-width="1502" data-height="640"></div></figure>
<p style="margin-left: 30px">7. If the count is 0, the card shows 0 and clicking it opens an empty list.</p>
<p style="margin-left: 30px">8. The Snoozes Ending in 7 Days card is removed from Home.</p>
<p style="margin-left: 30px">9. Merchants assigned to another user are not counted.</p>
<div data-type="panel-note"><p><span data-type="mention" data-user-id="6217e55f6a5742006a561199">@Dana Fridman</span> <strong>Not in the prototype:</strong> add the Quick Review card in place of Snoozes Ending in 7 Days: label, "~5 min" sign, count, tooltip, and the click to the No Risk and Low list (2.3). The screenshot above is from a patched copy of your prototype.</p></div>
<p style="margin-left: 30px"><strong>2.4 Card tooltips</strong></p>
<p style="margin-left: 30px">1. Hovering a card shows its tooltip:</p>
<p style="margin-left: 60px">• Assigned to You: "Merchants in To Review or Under Review assigned to you. Click to open them."</p>
<p style="margin-left: 60px">• Critical count on Assigned to You: titled "Critical assigned to you", text "Click to open them."</p>
<p style="margin-left: 60px">• Disputes With Reply: "Disputes on merchants assigned to you or unassigned, where Support has replied and is waiting on you."</p>
<p style="margin-left: 60px">• Quick Review: "Assigned to you or unassigned, in To Review or Under Review, with No Risk or Low Risk Level. Click to open them."</p>
<p style="margin-left: 60px">• Critical in Portfolio: "Critical merchants assigned to you or unassigned."</p>
<p style="margin-left: 60px">• Needs Action: "To Review + Under Review, assigned to you or unassigned."</p>
<p style="margin-left: 60px">• Unassigned: "Merchants that need action and have no assignee."</p>
<div data-type="panel-note"><p><span data-type="mention" data-user-id="6217e55f6a5742006a561199">@Dana Fridman</span> <strong>Not in the prototype:</strong> update the Disputes With Reply, Critical in Portfolio and Needs Action tooltips to the texts in 2.4.</p></div>
<h4>Part 3: Review First</h4>
<p style="margin-left: 30px"><strong>3.1 Tabs</strong></p>
<p style="margin-left: 30px">1. Atlas shows a panel titled "Review First" with two tabs: "Assigned to Me" and "Unassigned". Each tab shows its merchant count.</p>
<p style="margin-left: 30px">2. The panel opens on "Assigned to Me". If no merchant in Needs action is assigned to the user, it opens on "Unassigned".</p>
<p style="margin-left: 30px">3. Clicking a tab shows that list.</p>
<p style="margin-left: 30px">4. The panel header shows the text "Ranked by Risk Level, then likelihood of rejection". Hovering it explains the ranking: Risk Level first, then likelihood of rejection learned from the portfolio's past decisions, then age. Why Now explains a row and does not change the order.</p>
<p style="margin-left: 30px"><strong>3.2 List</strong></p>
<p style="margin-left: 30px">1. Each list shows up to 30 merchants in Needs action, in the ranked order.</p>
<figure data-type="media-single" data-layout="align-start" data-width="730" data-width-type="pixel"><div data-type="media" data-media-type="file" data-id="12664bc9-e2e9-4420-a891-c92cbeec00c7" data-collection="contentId-4514349067" data-alt="Review First, Assigned to Me tab" data-width="1477" data-height="339"></div></figure>
<p style="margin-left: 30px">2. Columns: #, Merchant, Risk Level, Riskiest Finding, Why Now. The Unassigned tab adds a Claim column.</p>
<p style="margin-left: 30px">3. Riskiest Finding shows the name of the top Finding. If the merchant has more Findings at that severity, a "+N" badge shows the count, and hovering it lists each Finding and its site.</p>
<p style="margin-left: 30px">4. If the merchant has no Findings, Riskiest Finding shows a dash.</p>
<p style="margin-left: 30px">5. Why Now shows a label and one line of detail. Hovering the detail shows the evidence.</p>
<p style="margin-left: 30px">6. Why Now takes the first label that applies, in this order: Dispute Reply, Snooze Ending (a snooze ends within 7 days), New in Monitoring (top Finding found by Monitoring in the last 14 days), Top Finding. A merchant with no Findings shows "No Findings".</p>
<p style="margin-left: 30px">7. The list area scrolls after about eight rows.</p>
<p style="margin-left: 30px">8. Clicking a row opens that merchant, with the list as the navigation queue.</p>
<p style="margin-left: 30px"><strong>3.3 Start Review</strong></p>
<p style="margin-left: 30px">1. On "Assigned to Me", with at least one merchant, Atlas shows a Start Review button.</p>
<p style="margin-left: 30px">2. Clicking it opens the first merchant in the list, with the whole list as the queue.</p>
<p style="margin-left: 30px">3. The button is not shown on "Unassigned".</p>
<p style="margin-left: 30px"><strong>3.4 Claim</strong></p>
<p style="margin-left: 30px">1. On "Unassigned", each row has a Claim button.</p>
<p style="margin-left: 30px">2. Clicking Claim assigns the merchant to the user. The click does not open the merchant.</p>
<p style="margin-left: 30px"><strong>3.5 Footer links</strong></p>
<p style="margin-left: 30px">1. The footer on "Assigned to Me" reads "[shown] of [total] assigned to you". The link "Open Full Queue" opens the Merchants page filtered to Assignee = the user and Needs action.</p>
<p style="margin-left: 30px">2. The footer on "Unassigned" reads "Top [shown] of [total] unassigned". The link "Open Unassigned" opens the Merchants page filtered to Assignee = No Assignee and Needs action.</p>
<p style="margin-left: 30px"><strong>Empty state</strong></p>
<p style="margin-left: 30px">• "Assigned to Me" with no merchants shows "No merchants assigned to you" and "Claim merchants from the Unassigned list to review them." If there are unassigned merchants, it shows a "View Unassigned" button that switches to the Unassigned tab.</p>
<p style="margin-left: 30px">• "Unassigned" with no merchants shows "No unassigned merchants" and "Merchants show here when they need action and have no assignee."</p>
<h4>Part 4: Merchant Outcomes by Month</h4>
<p style="margin-left: 30px"><strong>4.1 Chart</strong></p>
<p style="margin-left: 30px">1. Atlas shows a panel titled "Merchant Outcomes by Month" with the text "What happened to the merchants added each month, as of today".</p>
<p style="margin-left: 30px">2. The panel shows one row per month for the last four months, the current month last and labeled "to date". The current month is shown faded.</p>
<p style="margin-left: 30px">3. Each row shows the month, the number of merchants added, and a bar split into four outcomes: Approved with Findings, Approved, no Findings, Rejected or Terminated, Still open. A legend above the rows names them.</p>
<p style="margin-left: 30px">4. A segment shows its percentage when it is at least 7% of the bar wide.</p>
<p style="margin-left: 30px">5. Hovering a segment shows the number of merchants, the percentage of those added, and the definition of the outcome.</p>
<figure data-type="media-single" data-layout="align-start" data-width="730" data-width-type="pixel"><div data-type="media" data-media-type="file" data-id="85379344-881a-466d-a09e-2ffa38a608af" data-collection="contentId-4514349067" data-alt="Merchant Outcomes by Month with a segment hover" data-width="1477" data-height="493"></div></figure>
<p style="margin-left: 30px">6. For Still open, the hover also splits the number by Awaiting Results, To Review and Under Review, and gives the number older than 7 days.</p>
<p style="margin-left: 30px">7. For Rejected or Terminated, the hover also names the most common reasons.</p>
<p style="margin-left: 30px">8. Each row ends with the median days to decision. Hovering it shows the tooltip "Days to decision": "Median [X] days, slowest 10% over [Y] days. Merchants added this month and already decided."</p>
<p style="margin-left: 30px">9. Below the rows, Atlas shows one sentence comparing the Rejected or Terminated share of the latest full month with the month before, and the share of Approved, no Findings.</p>
<p style="margin-left: 30px"><strong>4.2 Share and Count</strong></p>
<p style="margin-left: 30px">1. A toggle at the top right switches between "Share" and "Count". It opens on "Share".</p>
<p style="margin-left: 30px">2. In Share, every bar is the same width and segments show percentages.</p>
<p style="margin-left: 30px">3. In Count, bar width is proportional to the merchants added that month, and segments show counts.</p>
<p style="margin-left: 30px"><strong>4.3 Segment filters</strong></p>
<p style="margin-left: 30px">Clicking a segment opens the Merchants page filtered to the merchants added in that month and:</p>
<p style="margin-left: 30px">1. Approved with Findings: Approved status and Has Findings.</p>
<p style="margin-left: 30px">2. Approved, no Findings: Approved status and No Findings.</p>
<p style="margin-left: 30px">3. Rejected or Terminated: Rejected and Terminated statuses, shown with inactive merchants.</p>
<p style="margin-left: 30px">4. Still open: Awaiting Results, To Review and Under Review statuses.</p>
<h4>Part 5: New Merchants page filters</h4>
<p style="margin-left: 30px"><strong>5.1 Dispute filter</strong></p>
<p style="margin-left: 30px">1. The Merchants page has a Dispute filter with the value "Needs your reply".</p>
<p style="margin-left: 30px">2. It lists merchants with at least one dispute in Needs your reply.</p>
<div data-type="panel-note"><p><span data-type="mention" data-user-id="6217e55f6a5742006a561199">@Dana Fridman</span> <strong>Not in the prototype:</strong> add a Dispute filter with the value "Needs your reply" to the Merchants page filters. Today it shows only as a chip after a Home click.</p></div>
<p style="margin-left: 30px"><strong>5.2 Findings filter</strong></p>
<p style="margin-left: 30px">1. The Merchants page has a Findings filter with the values "Has Findings" and "No Findings".</p>
<p style="margin-left: 30px">2. Has Findings lists merchants with at least one Finding. No Findings lists merchants with none.</p>
<div data-type="panel-note"><p><span data-type="mention" data-user-id="6217e55f6a5742006a561199">@Dana Fridman</span> <strong>Not in the prototype:</strong> add a Findings filter with "Has Findings" and "No Findings" to the Merchants page filters. Today it shows only as a chip after a Home click.</p></div>
<p style="margin-left: 30px"><strong>5.3 Date Added filter</strong></p>
<p style="margin-left: 30px">1. The Merchants page has a Date Added filter with a from date and a to date.</p>
<p style="margin-left: 30px">2. With both dates set, the list shows merchants added to the portfolio from the from date to the to date, both included.</p>
<p style="margin-left: 30px">3. With only a from date, the list shows merchants added on or after it. With only a to date, it shows merchants added on or before it.</p>
<p style="margin-left: 30px">4. A from date after the to date is not accepted, and the list does not change.</p>
<div data-type="panel-note"><p><span data-type="mention" data-user-id="6217e55f6a5742006a561199">@Dana Fridman</span> <strong>Not in the prototype:</strong> design the Date Added filter with a from date and a to date, the one-date case (5.3.3), and what the user sees when the from date is after the to date (5.3.4).</p></div>
<p style="margin-left: 30px"><strong>5.4 All new filters</strong></p>
<p style="margin-left: 30px">1. Each new filter can be set by hand on the Merchants page, and by a click on Home.</p>
<p style="margin-left: 30px">2. When set, each shows in the filter bar with the other active filters and can be cleared there.</p>
<p style="margin-left: 30px">3. New filters combine with the other active filters. The list shows only merchants that match all of them.</p>
<h2>Acceptance Criteria</h2>
<p><strong>Scenario: Quick Review card shows the count</strong></p>
<ul><li><p>Given 5 merchants in Needs action are No Risk or Low, and each is assigned to the user or unassigned</p></li><li><p>When the user opens Home</p></li><li><p>Then the Quick Review card shows 5 and "~5 min"</p></li><li><p>And the Snoozes Ending in 7 Days card is not shown</p></li></ul>
<p><strong>Scenario: Quick Review card filters the list</strong></p>
<ul><li><p>Given the Quick Review card shows 5</p></li><li><p>When the user clicks the card</p></li><li><p>Then the Merchants page lists 5 merchants</p></li><li><p>And the filters show Assignee = the user and No Assignee, Needs action, and Risk Level = No Risk and Low</p></li></ul>
<p><strong>Scenario: Quick Review excludes other merchants</strong></p>
<ul><li><p>Given the user has merchants assigned in Needs action with Medium, High and Critical Risk Levels</p></li><li><p>And a No Risk merchant in Needs action that is assigned to another user</p></li><li><p>And a Low merchant in Approved status</p></li><li><p>When the user opens Home</p></li><li><p>Then none of them is counted in Quick Review</p></li></ul>
<p><strong>Scenario: Quick Review with no merchants</strong></p>
<ul><li><p>Given no merchant assigned to the user or unassigned is No Risk or Low in Needs action</p></li><li><p>When the user clicks the Quick Review card showing 0</p></li><li><p>Then the Merchants page shows an empty list</p></li></ul>
<p><strong>Scenario Outline: Card click applies its filter</strong></p>
<ul><li><p>Given the user has merchants assigned</p></li><li><p>When the user clicks the &lt;card&gt; card</p></li><li><p>Then the Merchants page opens with &lt;filters&gt;</p></li></ul>
<table><thead><tr><th><p>card</p></th><th><p>filters</p></th></tr></thead><tbody><tr><td><p>Assigned to You</p></td><td><p>Assignee = the user; Needs action</p></td></tr><tr><td><p>Critical count on Assigned to You</p></td><td><p>Assignee = the user; Needs action; Risk Level = Critical</p></td></tr><tr><td><p>Disputes With Reply</p></td><td><p>Assignee = the user and No Assignee; Dispute: Needs your reply</p></td></tr><tr><td><p>Critical in Portfolio</p></td><td><p>Assignee = the user and No Assignee; Risk Level = Critical</p></td></tr><tr><td><p>Needs Action</p></td><td><p>Assignee = the user and No Assignee; Needs action</p></td></tr></tbody></table>
<p><strong>Scenario: Disputes With Reply</strong></p>
<ul><li><p>Given a merchant in Needs action with no dispute is assigned to the user, so Home shows five cards</p></li><li><p>And an unassigned merchant in To Review with a dispute in Needs your reply</p></li><li><p>And a merchant assigned to the user in Approved status with a dispute in Needs your reply</p></li><li><p>And a merchant assigned to another user with a dispute in Needs your reply</p></li><li><p>When the user opens Home</p></li><li><p>Then Disputes With Reply shows 2</p></li><li><p>And clicking it lists the unassigned merchant and the Approved merchant</p></li></ul>
<p><strong>Scenario: No merchants assigned to the user</strong></p>
<ul><li><p>Given no merchant in Needs action is assigned to the user</p></li><li><p>When the user opens Home</p></li><li><p>Then the cards are Unassigned, Quick Review, Critical in Portfolio and Needs Action</p></li><li><p>And clicking Unassigned opens the Merchants page filtered to Assignee = No Assignee and Needs action</p></li><li><p>And Quick Review counts unassigned No Risk and Low merchants in Needs action</p></li></ul>
<p><strong>Scenario: Review First opens on the right tab</strong></p>
<ul><li><p>Given the user has merchants assigned</p></li><li><p>When the user opens Home</p></li><li><p>Then Review First shows "Assigned to Me"</p></li><li><p>And when none is assigned it shows "Unassigned"</p></li></ul>
<p><strong>Scenario: Review First ranking</strong></p>
<ul><li><p>Given two merchants in Needs action, one Critical and one High</p></li><li><p>When Review First loads</p></li><li><p>Then the Critical merchant is listed above the High merchant</p></li></ul>
<p><strong>Scenario: Start Review</strong></p>
<ul><li><p>Given "Assigned to Me" lists 3 merchants</p></li><li><p>When the user clicks Start Review</p></li><li><p>Then the first listed merchant opens</p></li><li><p>And the other two are the next merchants in the queue</p></li></ul>
<p><strong>Scenario: Claim</strong></p>
<ul><li><p>Given "Unassigned" lists a merchant</p></li><li><p>When the user clicks Claim on its row</p></li><li><p>Then the merchant is assigned to the user</p></li><li><p>And the merchant is not opened</p></li></ul>
<p><strong>Scenario: Review First empty state</strong></p>
<ul><li><p>Given no merchant is assigned to the user and some are unassigned</p></li><li><p>When the user opens "Assigned to Me"</p></li><li><p>Then Atlas shows "No merchants assigned to you" and a "View Unassigned" button</p></li></ul>
<p><strong>Scenario Outline: Outcome segment click</strong></p>
<ul><li><p>Given November has merchants in &lt;outcome&gt;</p></li><li><p>When the user clicks the November &lt;outcome&gt; segment</p></li><li><p>Then the Merchants page lists merchants added 1 to 30 November with &lt;filters&gt;</p></li></ul>
<table><thead><tr><th><p>outcome</p></th><th><p>filters</p></th></tr></thead><tbody><tr><td><p>Approved with Findings</p></td><td><p>Approved; Has Findings</p></td></tr><tr><td><p>Approved, no Findings</p></td><td><p>Approved; No Findings</p></td></tr><tr><td><p>Rejected or Terminated</p></td><td><p>Rejected, Terminated</p></td></tr><tr><td><p>Still open</p></td><td><p>Awaiting Results, To Review, Under Review</p></td></tr></tbody></table>
<p><strong>Scenario Outline: New filter set by hand</strong></p>
<ul><li><p>Given the user is on the Merchants page</p></li><li><p>When the user sets &lt;filter&gt; to &lt;value&gt;</p></li><li><p>Then the list shows only merchants that &lt;match&gt;</p></li><li><p>And the filter shows in the filter bar</p></li></ul>
<table><thead><tr><th><p>filter</p></th><th><p>value</p></th><th><p>match</p></th></tr></thead><tbody><tr><td><p>Dispute</p></td><td><p>Needs your reply</p></td><td><p>have a dispute in Needs your reply</p></td></tr><tr><td><p>Findings</p></td><td><p>Has Findings</p></td><td><p>have at least one Finding</p></td></tr><tr><td><p>Findings</p></td><td><p>No Findings</p></td><td><p>have no Findings</p></td></tr><tr><td><p>Date Added</p></td><td><p>1 to 30 November</p></td><td><p>were added between 1 and 30 November</p></td></tr></tbody></table>
<p><strong>Scenario: Dispute filter matches any merchant status</strong></p>
<ul><li><p>Given a merchant in Approved status with a dispute in Needs your reply</p></li><li><p>When the user sets Dispute to Needs your reply</p></li><li><p>Then the merchant is listed</p></li></ul>
<p><strong>Scenario: Clear a new filter</strong></p>
<ul><li><p>Given Findings is set to No Findings</p></li><li><p>When the user clears it in the filter bar</p></li><li><p>Then the list shows merchants with and without Findings</p></li></ul>
<p><strong>Scenario: Date Added with one date</strong></p>
<ul><li><p>Given the user sets only the Date Added from date to 1 November</p></li><li><p>Then the list shows merchants added on or after 1 November</p></li></ul>
<p><strong>Scenario: Count view</strong></p>
<ul><li><p>Given the chart is in Share</p></li><li><p>When the user selects Count</p></li><li><p>Then segments show merchant counts</p></li><li><p>And bar width follows the merchants added that month</p></li></ul>
<p><strong>Scenario: Services panel</strong></p>
<ul><li><p>Given the portfolio has Monitoring on two cadences</p></li><li><p>When the user clicks the services link</p></li><li><p>Then the panel lists Onboarding and both Monitoring cadences with their next scan dates</p></li></ul>
<p><strong>Scenario: Add Merchants without permission</strong></p>
<ul><li><p>Given the user cannot add merchants</p></li><li><p>When the user opens Home</p></li><li><p>Then the Add Merchants button is not shown</p></li></ul>
<h2>Data</h2>
<p><strong>Baseline</strong></p>
<ul><li><p>Merchants reviewed per user per day: TBD. Source: Mixpanel.</p></li><li><p>Quick Review merchants per user: TBD. Source: Atlas database, merchants in Needs action with No Risk or Low.</p></li></ul>
<p><strong>Success measure</strong></p>
<ul><li><p>Increase the share of No Risk and Low merchants decided within one day of arriving: target TBD.</p></li><li><p>Home card clicks per card, to see which cards users open.</p></li></ul>
<h2>Open Questions / Assumptions</h2>
<ul><li><p>Confirm with Design whether "~5 min" stays fixed or scales with the number of merchants.</p></li></ul>
