# Aether VoiceOps - Founder-Operator Pilot Launch Brief

**Date:** 2024  
**Owner:** Solo Founder / Engineering Lead  
**Status:** Ready for Execution  
**Version:** 1.0

---

## 1. Product Summary

Aether VoiceOps is a self-hosted AI phone intake system that answers business calls 24/7, extracts structured customer information using natural language understanding, and delivers actionable dispatch data directly to your CRM or job management software. For service businesses, it's like having a professional receptionist who never sleeps, never misses a detail, and instantly converts every call into a booked appointment or service ticket—without interrupting the owner's day or requiring monthly per-seat licensing.

---

## 2. Core Customer Pain

**The Problem Every Local Service Business Faces:**

- **Missed Calls = Lost Revenue:** 60%+ of calls after hours or during busy periods go unanswered. Each missed call is $200–$800 in lost job value.
- **Bad Handwritten Intake:** Paper tickets, voice memos, and memory-based notes lead to errors, rework, and frustrated customers.
- **Owner Interruption:** The business owner answers every call while on a job, disrupting workflow and billable time.
- **After-Hours Lead Loss:** Emergency calls (locksmiths, restoration, HVAC) come at night when no one is available to answer.
- **Poor Dispatch Information:** Incomplete addresses, vague problem descriptions, and missing contact details cause wasted truck rolls and inefficient scheduling.

---

## 3. Pilot Offer

### What IS Included:
- Live AI phone number with custom business greeting
- Natural language call intake (service type, address, contact, urgency)
- Structured data output to webhook/CRM
- 24/7 call answering with human-like conversation
- Pilot dashboard showing call logs and intake summaries
- Up to 500 pilot calls included
- 14-day onboarding + setup support

### What IS NOT Included:
- Custom integrations beyond webhook (enterprise only)
- Multi-language support (English-only for pilot)
- SMS follow-up automation (Phase 2)
- Custom voice cloning (Pro tier only)
- SLA guarantees (production tier only)

### Pilot Setup Assumptions:
- Business has active phone line or can forward calls to pilot number
- Has basic CRM/job software or accepts CSV/webhook data
- Owner available for 30-minute onboarding call
- Willing to run pilot for 30 days with weekly check-ins

### Onboarding Requirements:
- Business name and service area
- Preferred business hours (for greeting customization)
- Webhook URL or email for data delivery
- Sample job types to train intent recognition (5–10 examples)

---

## 4. Initial Pricing Recommendation

### Pricing Logic:
Value-based pricing anchored to **cost of missed calls** vs. **revenue captured**. Average service job = $400–$800. Capturing 2–3 additional jobs/month pays for the entire service. Self-hosted = no per-call fees, sovereign control = premium positioning.

### Tier Structure:

| Tier | Price | Setup Fee | Call Volume | Features |
|------|-------|-----------|-------------|----------|
| **Pilot** | $497/mo | $997 (one-time) | 500 calls | Core intake, webhook, dashboard, onboarding |
| **Standard** | $997/mo | $1,497 | 2,000 calls | All pilot features + SMS follow-up, multi-number support |
| **Pro** | $2,497/mo | $2,997 | Unlimited | All standard + custom voice, priority support, SLA, custom integrations |

**Annual Discount:** 15% off if paid annually  
**Self-Hosted Premium:** +$500/mo for on-premise deployment (Pro only)

---

## 5. Ideal First Customers

### Ranking by Ease of Close:

1. **Electrical Contractors** (Priority #1)
   - High-ticket jobs ($500–$5,000+)
   - Emergency service calls common
   - Owners often on jobsites, missing calls
   - Tech-forward, early adopters in trade

2. **HVAC Companies**
   - Seasonal urgency (summer/winter peaks)
   - After-hours emergency demand
   - Established CRM usage (ServiceTitan, Housecall Pro)
   - Strong word-of-mouth networks

3. **Plumbers**
   - Similar emergency profile to HVAC
   - High call volume during peak seasons
   - Owners frequently unavailable on jobs

4. **Locksmiths**
   - 24/7 emergency model = perfect fit
   - Immediate revenue impact from missed calls
   - Smaller teams = easier decision-making

5. **Garage Door / Restoration**
   - Restoration = high urgency, high value
   - Garage door = commoditized but high call volume
   - Good for expanding beyond core trades later

---

## 6. Sales Talking Points

### Short Pitch (30 seconds):
"Your competitors are losing 40% of their calls after hours or during busy times. We install an AI receptionist that answers every call, captures all the details your dispatcher needs, and books appointments while you're on a job. It pays for itself with two extra jobs per month."

### Value Statement:
"A single missed emergency call costs you $400–$800 in lost revenue. VoiceOps captures every call 24/7 with human-quality conversation and delivers structured dispatch data to your CRM—so you never lose a lead again."

### Objection Handling:

**"I already have a receptionist."**  
"Great—this handles overflow and after-hours so your team focuses on complex calls. You're not replacing humans; you're capturing revenue you're currently losing."

**"AI sounds robotic."**  
"Our model is trained on real service conversations. Try a demo call yourself—you'll hear the difference."

**"What about data privacy?"**  
"We're self-hosted. Your customer data never leaves your infrastructure. That's why we're built for businesses that can't risk cloud vendors selling their data."

**"Why not use Google Voice / Call Forwarding?"**  
"They answer calls—they don't understand them. VoiceOps extracts structured data (address, problem type, urgency) and pushes it to your CRM automatically."

### Why Self-Hosted / Sovereign Matters:
- No vendor lock-in or sudden price hikes
- Customer data stays in your control (GDPR/compliance)
- No third-party AI training on your business conversations  
- Can deploy on-premise for regulated industries
- Long-term cost predictability vs. per-call SaaS fees

---

## 7. Demo Flow

### Recommended Scenario: Inbound Emergency Call

**Step 1: Caller Dials Business Number**  
AI answers: "Thanks for calling [Business Name]. This is [AI Name], your virtual dispatcher. How can I help you today?"

**Step 2: Caller States Problem**  
Caller: "Hi, my power went out in half the house and I think it's a breaker issue."

**Step 3: AI Extracts Key Fields**  
AI asks clarifying questions naturally:
- "What's your service address?" → [CAPTURE ADDRESS]
- "What's the best phone number to reach you?" → [CAPTURE PHONE]
- "Are you at the property now?" → [CAPTURE LOCATION STATUS]
- "Is this an emergency or can it wait until morning?" → [CAPTURE URGENCY]

**Step 4: AI Confirms & Sets Expectations**  
AI: "Got it. I've logged this as a priority electrical issue at [address]. I'll send this directly to [Business Name]'s dispatch team and they'll call you within 30 minutes to confirm arrival time."

**Step 5: Show Dashboard Output**  
Display structured intake summary:
```json
{
  "caller_phone": "555-XXX-XXXX",
  "service_address": "123 Main St, City, ST",
  "service_type": "Electrical - Breaker Issue",
  "urgency": "High",
  "notes": "Power out in half of house",
  "timestamp": "2024-XX-XXTXX:XX:XXZ"
}
```

**Step 6: Close the Demo**  
"This is what happens with every call—24/7. Want to run a 30-day pilot on your emergency line?"

---

## 8. 14-Day Go-To-Market Plan

### Targets & Goals:
- **Outreach Targets:** 50 local electrical contractors (Google Maps + Yelp + Angi)
- **Demos Scheduled:** 15 demos over 14 days (1–2/day)
- **Pilot Closes Target:** 3–5 pilots signed ($3K–$5K MRR pipeline)

### Daily Execution Checklist:

**Day 1–2: Foundation**  
☐ Build lead list of 50 electricians (name, phone, website)  
☐ Record demo call scenario (3 minutes max)  
☐ Create one-page offer sheet (PDF)  
☐ Set up demo calendar link (Calendly)  

**Day 3–7: Outreach Wave 1**  
☐ Send personalized emails to top 25 leads (use VoiceOps to answer their own number first as research)  
☐ Make cold calls to remaining 25 leads using script  
☐ Goal: Book 8 demos  

**Day 8–10: Demo Sprint**  
☐ Conduct scheduled demos (morning/afternoon slots)  
☐ Send follow-up email within 2 hours of each demo with pricing sheet  
☐ Goal: Close 2 pilots  

**Day 11–14: Follow-Up & Close**  
☐ Call back non-responders from Wave 1  
☐ Offer pilot discount for immediate signup (first 3 only)  
☐ Onboard signed pilots within 48 hours  
☐ Goal: Close 1–3 additional pilots  

### Weekly Metrics Check:
- Emails sent / open rate / reply rate  
- Calls made / connect rate / demo booked rate  
- Demos conducted / close rate  
- Pilots signed / activation rate  

---

## 9. Required Assets

### Asset Checklist:

☐ **One-Page Offer Sheet** (PDF)  
   - Value prop headline  
   - Pilot tier features  
   - Pricing summary  
   - CTA with QR code to demo calendar  

☐ **Pricing Sheet** (PDF + Web Page)  
   - Tier comparison table  
   - ROI calculator embedded  
   - FAQ section  

☐ **Demo Recording** (3-minute video + audio)  
   - Full inbound call scenario  
   - Dashboard walkthrough  
   - Hosted on private Vimeo/YouTube link  

☐ **Screenshot Pack** (ZIP)  
   - Call intake dashboard  
   - Structured data output example  
   - Webhook integration view  
   - Mobile-friendly view  

☐ **ROI Calculator** (Excel/Google Sheets)  
   - Input: avg job value, calls/day, missed-call rate  
   - Output: annual revenue at risk vs. VoiceOps cost  

☐ **Intake Form Example** (PDF + JSON sample)  
   - Before/after comparison (handwritten vs. structured)  
   - Real anonymized example from pilot  

---

## 10. Success Metrics

### Pilot Success KPIs:

| Metric | Target | Measurement Method |
|--------|--------|-------------------|
| Calls Answered | 98%+ | Call log vs. total inbound |
| Fields Captured | ≥6 per call | Structured data completeness score |
| Booked Appointments | ≥40% conversion | CRM integration tracking |
| Avg Call Duration | 2–4 minutes | Call analytics dashboard |
| Demo-to-Pilot Conversion | ≥25% | Sales funnel tracking |

### Weekly Pilot Health Check:
1. Review missed calls during pilot period  
2. Audit structured data quality (random sample of 10 calls)  
3. Interview pilot customer on perceived value  
4. Calculate ROI based on captured leads vs. baseline  

### Pilot-to-Paid Conversion Target:
- **Goal:** ≥80% of pilots convert to paid Standard/Pro tier  
- **If below target:** Identify friction points in Week 2 check-in  

---

## Next Actions (Founder Checklist)

☐ Review this brief with engineering team for technical feasibility gaps  
☐ Assign asset creation deadlines (offer sheet by Day 1, demo recording by Day 2)  
☐ Build lead list template in spreadsheet/CRM  
☐ Schedule first outreach block on calendar (Day 3 morning)  
☐ Set up demo calendar link and embed in all outbound comms  

---

*This document is a living artifact. Update weekly based on pilot learnings and sales feedback.*
