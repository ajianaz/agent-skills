---
name: mobile-ux-psychology
description: "Mobile UI/UX design principles grounded in behavioral psychology and A/B test data. 38 principles across 5 parts - conversion psychology, navigation design, design thinking, advanced interaction patterns, and 2026 trends. Based on UXPeak channel analysis (10 videos). Covers ecommerce, onboarding, forms, empty states, tracking, personalization, and more."
tags: [mobile, ui, ux, design, psychology, conversion, pricing, paywall, onboarding, navigation, ecommerce, forms, personalization, trends]
---

# Mobile UX Psychology

Behavioral psychology-backed design patterns for mobile apps. Every pattern here is backed by real A/B test data or design research, not just opinion. Use this skill when designing or reviewing any screen that involves: conversion, pricing, onboarding, booking, retention, navigation, or ecommerce.

---

## Core Philosophy

> **"Users don't buy from sales pitches, they buy from safety nets."**
> **"Navigation should be felt, not seen."**

The fundamental shift: design should make users feel **safe**, not **sold**. Every screen should answer the question the user is actually asking — not the question you want them to ask.

---

# Part 1: Conversion & Pricing Psychology

## Principle 1: Ask Easy Questions, Not Hard Ones

**The Problem:** When you show a paywall/pricing screen, the user's brain asks: "Is this worth $X/month?" That's a brutal question to land on someone who just opened your app 30 seconds ago.

**The Pattern:** Shift the framing from "is this worth it?" to "can I try this for free?"

| ❌ Hard Question | ✅ Easy Question |
|---|---|
| "Get access to 1000+ games — $19/mo" | "How your free trial works" |
| "Subscribe and start 7 days free" | "Start my free trial" |
| "Is this worth $19?" | "Can I try this for free?" |

### Implementation Checklist
- [ ] Headline describes the **free/low-commitment action**, not the paid product
- [ ] Price is mentioned in context of trial/timeline, not as the primary ask
- [ ] CTA button uses action words (Start, Try, Explore) not commitment words (Subscribe, Buy, Commit)
- [ ] Show a clear timeline of what happens: Day 1 → Day 5 → Day 7

### Applicable To
- Paywall screens (Gofin subscription, Usago premium)
- Onboarding conversion flows
- Feature unlock prompts
- Upgrade nudges

---

## Principle 2: Transparency Bias

**The Insight:** When a company proactively reveals a potential downside, users trust them MORE, not less. It feels like the company is on your side.

**The Pattern:** Tell users about the charge BEFORE it happens. "Day 5: We'll remind you. Day 7: Your first charge begins. Cancel anytime before."

### Implementation Checklist
- [ ] Show the trial timeline explicitly (Day 1, Day 5, Day 7)
- [ ] Include a "we'll remind you before charging" line
- [ ] Make cancellation easy to find and understand
- [ ] Use "cancel anytime before" language
- [ ] Never hide the recurring nature — state it openly

---

## Principle 3: Specificity Is Trust

**The Insight:** Vague promises create doubt. Specific numbers create trust. Round numbers (100, 200, 500) subconsciously feel like estimates or fake.

| ❌ Vague (creates doubt) | ✅ Specific (builds trust) |
|---|---|
| "Quick setup" | "Start in 2 taps" |
| "Fast delivery" | "Delivery in 23 minutes" |
| "5★ rating" | "4.9★ from 221 reviews" |
| "Easy checkout" | "Checkout in 3 steps" |

**Why it works:** Your brain hates uncertainty. A specific number kills all questions at once.

### Implementation Checklist
- [ ] Every CTA has a specificity qualifier ("in 2 taps", "in 30 seconds")
- [ ] Star ratings use specific decimals (4.8★, 4.9★) — never round 5.0
- [ ] Review counts are exact (221, 2,847) — never rounded
- [ ] Process steps are numbered, not described vaguely

---

## Principle 4: Visual Commitment

**The Insight:** You can't commit to something you can't visualize. Show what they'll actually get, not decorative art. Bridge the imagination gap — users can't "pick up" products online.

| ❌ Decorative | ✅ Concrete |
|---|---|
| Abstract space art illustration | Actual game characters/screenshots |
| Isolated product on white background | Product in use with contextual elements |
| Generic hero image | Real product screenshots |

### Implementation Checklist
- [ ] Hero image shows actual product/content in use, not abstract art
- [ ] Feature descriptions include real screenshots
- [ ] Product images show context of use, not isolated shots
- [ ] Preview content is authentic, not stock

---

## Principle 5: Fixed Prices Over Ranges

**The Insight:** Price ranges create "mental negotiation" — the user tries to calculate what they'll actually pay. Fixed prices create simple comparison.

| ❌ Price Range | ✅ Fixed Price |
|---|---|
| "$13 to $17" | "$15" |
| "From $89/night" | "€445 total for 5 nights" |

### Implementation Checklist
- [ ] Show one price per option, not ranges
- [ ] For bookings: show total price, not per-night
- [ ] Never make the user calculate the total themselves

---

## Principle 6: Sensory Language

**The Insight:** Make users feel the experience before they purchase. Use concrete, sensory details.

| ❌ Abstract | ✅ Sensory |
|---|---|
| "Beach access" | "You don't have to walk 10 minutes to reach the beach" |
| "Central location" | "2 minutes from the train station" |
| "Spacious room" | "Wake up to ocean views from your king bed" |

### Implementation Checklist
- [ ] Describe what the user will SEE, HEAR, FEEL, DO
- [ ] Use specific spatial details (distances, directions)
- [ ] Paint a picture of the experience, not just the feature

---

## Principle 7: Concrete Over Abstract

**The Insight:** Concrete numbers and day names make experiences feel real.

| ❌ Abstract | ✅ Concrete |
|---|---|
| "March 28 to April 2" | "Friday, March 28 to Wednesday, April 2" |
| "5 nights" badge | No duration indicator |

### Implementation Checklist
- [ ] Show day names alongside dates
- [ ] Add duration badges ("5 nights", "3 days")
- [ ] Use arrival/departure language, not check-in/check-out

---

## Principle 8: Address Objections Pre-emptively

**The Insight:** The #1 booking objection is "what if my plans change?" Address it BEFORE the user asks.

### Implementation Checklist
- [ ] Identify top 3 objections for each conversion screen
- [ ] Place objection-handlers NEAR the CTA
- [ ] Use visual indicators (shields, badges, green checkmarks)
- [ ] Be specific: "Free cancellation before March 26" > "Free cancellation"

---

## Principle 9: Ownership Language

**The Insight:** "My" creates psychological ownership before commitment. "Start my free trial" > "Start your free trial."

### Implementation Checklist
- [ ] CTA text uses first-person where natural ("my", "me")
- [ ] Post-trial UI reinforces ownership ("My games", "My library")

---

## Principle 10: Reframe Cost as Convenience

**The Insight:** Adding time/availability context reframes a cost decision into a convenience decision.

| ❌ Pure Cost | ✅ Cost + Convenience |
|---|---|
| "$15 ride" | "$15 · 2 minutes away" |
| "€89/night" | "€89/night · 5 nights · €445 total" |

---

## Principle 11: Halo Effect via Status Badges

**The Insight:** A subtle status badge (bestseller, new arrival, top rated) *above* the product title immediately frames the user's entire perception, elevating perceived value before they read a single detail.

**Pattern:** Visual anchor → cognitive framing → elevated perceived value

### Implementation Checklist
- [ ] Place status badges ABOVE the product title (not below or beside)
- [ ] Use subtle but clearly visible styling — should be noticed, not stared at
- [ ] Rotate badges contextually (new arrival, bestseller, trending, top rated)
- [ ] Don't over-use — one badge per item maximum

---

## Principle 12: Social Proof Anchors with Urgency

**The Insight:** "500+ sold this week" shifts thinking from "should I be the first to try?" to "hundreds are buying this, it must be great."

**Pattern:** Isolated buyer anxiety → social proof with temporal urgency → join-the-crowd effect

### Implementation Checklist
- [ ] Use fire icon or attention-grabbing visual alongside social proof text
- [ ] Include temporal qualifier: "this week", "today", "this month"
- [ ] Use specific numbers (not "many" or "lots")
- [ ] Place near CTA for maximum conversion impact

---

## Principle 13: Replace Dropdowns with Visual Swatches

**The Insight:** Dropdowns are "lazy design" — force click, scroll, and read. Visual swatches bring options into the open with zero effort.

**Pattern:** Hidden dropdown → visible visual swatches → zero-effort selection

### Implementation Checklist
- [ ] Replace dropdowns with visual swatches where possible (size, color, flavor, quantity)
- [ ] Make each option instantly scannable without interaction
- [ ] Show selection state clearly (border, checkmark, tint)

---

## Principle 14: Micro-Interactions for Pre-Purchase Anxiety

**The Insight:** Good UX anticipates questions and delivers reassuring information at the *exact moment of hesitation*. When hovering over an option, show a tooltip: "Light, tart, and not overly sweet."

**Pattern:** User hesitates → contextual tooltip/info appears → anxiety relieved

### Implementation Checklist
- [ ] Identify moments of user hesitation (choosing options, seeing price)
- [ ] Prepare reassuring micro-content for each hesitation point
- [ ] Deliver info on hover/long-press/tap — not on a separate page

---

## Principle 15: Nudge Higher Value with Selection Cards

**The Insight:** Replace visually equal radio buttons with side-by-side selection cards. Default the higher-value option as selected with tinted background + "Most Popular" tag. Bring reassuring details *inside* the card.

**Pattern:** Equal radio buttons → visually highlighted preferred option with inline reassurance → higher AOV

### Implementation Checklist
- [ ] Use cards instead of radio buttons for plan/tier selection
- [ ] Pre-select the recommended option (visual highlight + label)
- [ ] Include reassurance details INSIDE the card ("Save 15%, cancel anytime")
- [ ] Higher-value option should feel like the obvious, safe choice

---

## Principle 16: Progressive Disclosure for Upselling

**The Insight:** When user clicks "one-time purchase," smoothly expand to reveal tiered options (1-month, 2-month at 10% off, 3-month at 20% off). Clean initial view, rewards clicks with money-saving options.

**Pattern:** Clean initial view → click reveals progressive options → user-driven upsell

### Implementation Checklist
- [ ] Keep initial selection interface minimal and clean
- [ ] Reveal upsell options on interaction (not before)
- [ ] Frame upsell as "saving money" not "spending more"
- [ ] Give user autonomy — never force the upsell

---

## Principle 17: Aspirational Button Copy

**The Insight:** "Add to Cart" is purely transactional. "Start My Journey" makes clicking feel like a positive step. Soften transactional language into aspirational language.

| ❌ Transactional | ✅ Aspirational |
|---|---|
| "Add to Cart" | "Start My Journey" |
| "Buy Now" | "Get Started" |
| "Subscribe" | "Unlock Everything" |
| "Order Now" | "Start Feeling Great" |

### Implementation Checklist
- [ ] CTA reflects the OUTCOME, not the transaction
- [ ] Use verbs that imply progress (Start, Begin, Unlock, Discover)
- [ ] Match CTA copy to the emotional promise of the product

---

## Principle 18: Domain-Specific Trust Badges

**The Insight:** Generic badges ("Free Shipping", "Made in USA") don't build deep trust anymore — shoppers expect them. Use custom illustrated badges tailored to what the *specific* audience cares about.

| ❌ Generic Trust Badges | ✅ Domain-Specific Trust Badges |
|---|---|
| "Free Shipping" | "100% Vegan" |
| "Secure Checkout" | "Third-Party Tested for Heavy Metals" |
| "Money Back Guarantee" | "60-Day Satisfaction Guarantee" |

### Implementation Checklist
- [ ] Identify what YOUR specific audience worries about most
- [ ] Create illustrated custom badges that answer unspoken questions
- [ ] Place badges near the CTA / price area
- [ ] Use visual icons that reinforce the message

---

# Part 2: Mobile Navigation Design

## Principle 19: Bottom Nav Is Prime Real Estate

Bottom navigation represents the top-level structure of your app — one of the most tapped, most used areas. Every icon, label, and micro-interaction must be strategic.

### Tab Selection
**Good candidates:** Home/feed/dashboard, Search/Discover, Add/Create, Messages/Notifications, Profile
**Bad candidates:** Help/FAQ (belongs in profile), Log out, Legal pages, Back/forward buttons, Logo

### Tab Count: 3-5 (Max 6)
Too many tabs → each gets smaller/harder to tap → choice paralysis. Sweet spot of 3-5 gives enough options without crowding.

---

## Principle 20: CTA Button in Center

Create, Order, Post — placed centrally for prominence and thumb reach. Serves dual purpose: stand out visually + encourage action. Especially effective on larger devices where center is natural thumb zone.

---

## Principle 21: Know Your Users Before Designing Nav

| User Type | Navigation Style |
|---|---|
| Younger / tech-savvy | May work with icons-only (minimalist) |
| Older / less familiar | Always include text labels below icons |

Consider: tech comfort, age range, problems solved, devices used.

---

## Principle 22: Bottom Nav Size Specs

| Element | Size Guideline |
|---|---|
| **Icon size** | ~24px (recognizable without dominating) |
| **Home indicator** | ~34px (don't overlap) |
| **Labels** | 10-12px (smaller = accessibility issues) |
| **Tap area** | Minimum 44×44px (Apple HIG standard) |

Design for 2-3 mobile device widths for consistent experience.

---

## Principle 23: Respect Safe Area / Home Indicator

Don't modify, hide, or overlap the home indicator. If nav is too low: users accidentally trigger home swipe, one-handed use suffers.

**Fix:** Respect device safe area, ensure spacing above home indicator, test on real device via Figma Mirror.

---

## Principle 24: Active State = 2+ Visual Changes (Critical)

Apply **at least 2 visual changes** for active state:
- Icon style: outline → filled
- Color: to brand/active color
- Text: darker + bolder/thicker weight

Only changing text (leaving icon unchanged) is NOT distinct enough.

**Clever exception:** Switch outline → filled for active tab only (while keeping consistent icon style for inactive).

---

## Principle 25: Navigation Separation (The #1 Pro Mistake)

Not separating nav from content is "one big mistake even pro designers keep making."

Methods of separation:
- Subtle 1px border/outline above nav bar
- Different background color (white screen → light gray nav = depth)
- Soft shadow above nav (floating/elevated effect — keep subtle)

**Avoid:** Overly large/harsh shadow (draws attention from content).

---

## Principle 26: Neutral Navigation Colors

Use white, gray, or dark tones for nav. Reserve brighter/primary colors for key actions on the main screen. Navigation should complement, not compete with content.

### Inactive State Contrast
- Don't make inactive icons too faint (accessibility issue)
- Use slightly reduced opacity for inactive elements
- **WCAG minimum:** 3:1 contrast ratio for graphical elements
- Test with WebAIM contrast checker

---

## Principle 27: Notification Badges — Use Sparingly

Small colored circles/numbers in top-right corner of nav icon.

Rules:
- Add outline around badge for polished look
- Keep numbers easy to read (avoid tiny/stylized fonts)
- **Critical:** Only for essential notifications — overuse → notification fatigue
- Choose badge color that stands out but feels consistent

---

## Principle 28: Nav Micro-Interactions That Delight

| Interaction | Pattern |
|---|---|
| **Tap feedback** | Color change, scale up, or ripple effect |
| **Tab switching** | Sliding underline or smooth icon animation (don't snap) |
| **Screen transitions** | Soft fade or side-slide (don't teleport) |

These details separate boring designs from apps that feel amazing.

---

# Part 3: Design Thinking Framework

## UX vs UI

| Dimension | UX Design | UI Design |
|---|---|---|
| Focus | Overall feel & journey | Visual elements & interaction |
| Includes | User needs, flows, wireframes | Typography, spacing, colors, icons |
| Goal | Intuitive, efficient, enjoyable | Intuitive and visually appealing |
| Quote | "UX makes an app enjoyable" | "UI makes it beautiful" |

**You need BOTH to create something people love.**

---

## 5-Stage Design Thinking

### Stage 1: Empathize — Know Your Users
- User interviews with open-ended questions
- Output: User personas, user journey maps, affinity diagrams

### Stage 2: Define — Pinpoint the Problem
- Create a **specific** problem statement
- ❌ "People need a way to sell digital products" (too vague)
- ✅ "Independent creators need a way to reach a wider audience and handle transactions securely when selling digital products"
- Frame as "How might we...?" question

### Stage 3: Ideate — Generate Many Ideas
- Tools: whiteboards, sticky notes, Miro/Mural
- Start wireframing (low → mid → high fidelity)

### Stage 4: Prototype — Add Interactivity
- Core difference from wireframes: **interactivity**
- Clickable buttons, transitions, animations
- Finalize UI: colors, fonts, visual elements
- Run user testing on interactive prototype

### Stage 5: Test — Validate with Real Users
- Observe real users navigating the product
- Identify confusing or hard-to-use parts
- **NOT linear** — go back to earlier stages as insights emerge

---

# Quick Reference: Design Checklists

## Conversion Screen Checklist

### Before CTA
- [ ] Does the headline ask an EASY question?
- [ ] Is there a clear trial/timeline?
- [ ] Are objections addressed pre-emptively?
- [ ] Is the product visualized in context (not decorative)?
- [ ] Is pricing specific (no ranges)?
- [ ] Are there social proof + urgency signals?
- [ ] Is there aspirational copy?

### The CTA Button
- [ ] Uses action word, not commitment word
- [ ] Includes specificity ("2 taps", "30 seconds")
- [ ] Uses ownership language ("my trial")
- [ ] Reflects outcome, not transaction

### After CTA (Reassurance)
- [ ] Shows what happens next (timeline)
- [ ] Transparency about charges
- [ ] Easy cancellation visible
- [ ] Trust signals (shields, badges)

## Bottom Navigation Checklist
- [ ] 3-5 tabs (max 6)
- [ ] 44×44px minimum tap targets
- [ ] CTA button in center
- [ ] Active state has 2+ visual changes
- [ ] One consistent icon style
- [ ] Text labels included (unless power-user app)
- [ ] Separated from main content (border/shadow/color)
- [ ] Neutral color palette (save bright for main content)
- [ ] Respects safe area / home indicator
- [ ] Micro-interactions on tap and tab switch

## Ecommerce Product Page Checklist
- [ ] Status badge above product title (halo effect)
- [ ] Contextual lifestyle imagery (not isolated product)
- [ ] Specific numbers (4.9★, 221 reviews)
- [ ] Social proof with urgency ("500+ sold this week")
- [ ] Visual swatches replace dropdowns
- [ ] Selection cards with pre-highlighted recommended option
- [ ] Progressive disclosure for bundle upselling
- [ ] Domain-specific trust badges
- [ ] Aspirational CTA copy

---

## Anti-Patterns to Avoid

| Anti-Pattern | Why It Fails | Fix |
|---|---|---|
| Feature-list paywall | Asks "is this worth it?" too early | Timeline-based free trial explanation |
| Price ranges | Creates mental negotiation | Fixed price per option |
| Decorative hero images | Doesn't show what user gets | Real product screenshots in context |
| "Subscribe" CTA | Commitment weight scares users | "Start" / "Try" / "Explore" |
| Vague time promises | Creates uncertainty | Specific numbers ("2 taps", "23 min") |
| Hiding cancellation info | Creates distrust | Proactive transparency |
| Abstract dates | Feels like a calendar | Day names + duration badges |
| No total price | Hidden fee anxiety | Show total upfront |
| Corporate language on CTA | Feels distant | First-person ownership language |
| Generic trust badges | Users expect them | Domain-specific, illustrated badges |
| Isolated product photos | Can't visualize ownership | Lifestyle/contextual imagery |
| Dropdowns for options | Hidden choices = effort | Visual swatches |
| Equal radio buttons | No guidance toward best value | Selection cards with highlighted option |
| Too many nav tabs | Choice paralysis, smaller targets | 3-5 tabs max |
| Identical active/inactive nav | Can't tell where you are | 2+ visual changes for active state |
| Nav merged with content | Looks broken, accidental swipes | Border, shadow, or color separation |
| Notification badge abuse | Fatigue, ignored | Sparingly, essential notifications only |
| Round numbers for ratings | Feels fake/estimated | Specific decimals (4.8★, 4.9★) |

---

# Part 4: Advanced Interaction Patterns

## Principle 29: Personalization by User Maturity

**The Insight:** Not all users are the same. New, repeat, and power users need different default interfaces.

| User Type | Interface Needs |
|---|---|
| **New user** | Simple onboarding, guided goals, curated suggestions |
| **Repeat user** | Recent data, quick actions, daily plans |
| **Power user** | Detailed stats, advanced features, optimization tools |

**Pattern:** Personalized greetings ("Hi Emily" vs generic header), conversational copy ("How long did you sleep?" vs formal phrasing), pre-filled contexts.

### Implementation Checklist
- [ ] Define 2-3 user maturity levels (new/returning/power)
- [ ] Design distinct default states for each level
- [ ] Use personalization tokens (name, recent activity)
- [ ] Use conversational phrasing in data-entry flows
- [ ] Never show everyone the same screen

---

## Principle 30: Smart Search — Pre-Fill Intent

**The Insight:** A blank search bar is a dead end. Users tapping search are expressing intent — help them.

**Pattern:** Show 3 categories of suggestions below the search bar:
1. **Recent searches** (what they looked for before)
2. **Popular items** (what most people search for)
3. **Personalized recommendations** (based on their behavior)

These don't block experienced users (they can ignore and type) but reduce friction for uncertain users.

### Implementation Checklist
- [ ] Never show a completely empty search state
- [ ] Include recent searches (most relevant to returning users)
- [ ] Include popular/trending searches
- [ ] Include personalized suggestions based on behavior
- [ ] Ensure hints are dismissible (one clear way to start typing)

---

## Principle 31: Design Post-Purchase Tracking as Experience

**The Insight:** The post-purchase wait is full of anxiety. Great design reduces that stress and answers questions before they're asked.

| ❌ Stressful Tracking | ✅ Confident Tracking |
|---|---|
| Plain text data dump (order #, dates) | Visual timeline with progress indicator |
| No courier info | Courier photo + call/message buttons |
| Status codes | Confident status messages ("Your order is being prepared!") |
| No next steps | Clear next steps and estimated arrival |

### Implementation Checklist
- [ ] Visual progress indicator (not just text status)
- [ ] Human courier info (photo, name, contact button)
- [ ] Confident, reassuring status messages
- [ ] Clear next steps at each stage
- [ ] Structured item list, not just a number

---

## Principle 32: Empty States Are Engagement Moments

**The Insight:** Empty states are not dead ends — they're prime engagement moments.

| ❌ Dead End | ✅ Opportunity |
|---|---|
| "You have no projects" | Friendly message + illustration + "Create your first project" CTA |
| Empty list with gray text | Suggested items + tips + primary action button |
| "No results found" | Search suggestions + popular items + "Browse all" |

### Implementation Checklist
- [ ] Design every empty state with 4 elements: (1) reassurance, (2) illustration, (3) suggested next steps, (4) primary CTA
- [ ] Empty states should feel warm, not broken
- [ ] Include actionable guidance, not just informational text

---

## Principle 33: Selection Over Manual Input

**The Insight:** Pre-built option chips are faster and error-free vs. free-text input. Always prefer selection when the option set is known.

**Pattern:** Replace free-text fields with smart suggestion chips. Include an "Other" option with manual input fallback for edge cases.

| ❌ Free Text | ✅ Selection Chips |
|---|---|
| Type your job title | [Designer] [Developer] [Marketer] [Other] |
| Enter amount | [$10] [$25] [$50] [$100] [Custom] |

### Implementation Checklist
- [ ] Audit every free-text field — can the common answers be predicted?
- [ ] Use chips/pills for known option sets
- [ ] Keep manual input as escape hatch only ("Other" option)
- [ ] Add icons/visuals to chips for personality

---

## Principle 34: Match Input Method to Frequency

**The Insight:** Two types of numeric input need different UI patterns.

| Input Type | Context | Best Method |
|---|---|---|
| **One-time setup** | Weight, age, height | Scroll wheels, sliders (low effort, known ranges) |
| **Frequent/repeated** | Food logging, calorie tracking, daily entries | Text fields, steppers (fast, precise, not fiddly) |

A slider that's fine for one-time setup becomes infuriating on daily use.

### Implementation Checklist
- [ ] Audit every number input: is it one-time or frequent?
- [ ] One-time: scroll wheels/sliders OK
- [ ] Frequent: text fields/steppers — must be fast
- [ ] Never use sliders for data users enter daily

---

## Principle 35: F-Pattern Alignment

**The Insight:** Users scan in F-pattern (left-to-right, top-to-bottom on left edge). Place interaction controls on the left side to align with natural scanning.

**Apply:** Radio buttons, selection chips, primary controls on the left axis. Mirror for RTL languages.

### Implementation Checklist
- [ ] Primary controls aligned to the left (LTR) or right (RTL)
- [ ] Labels and descriptions flow right from controls
- [ ] Most important actions in top-left scanning path
- [ ] Reduce unnecessary eye movement

---

## Principle 36: Recognition Over Recall

**The Insight:** Show identity cues (avatars, names, last 4 digits) for critical actions. Don't make users remember information they've already given you.

**Pattern:** Profile photos/icons next to recipients instead of account numbers. Familiar faces reduce accidental actions and increase confidence.

### Implementation Checklist
- [ ] Show avatars/icons next to people, accounts, items
- [ ] Display last-used items prominently
- [ ] Use visual identity cues for all critical actions (payments, transfers, deletes)
- [ ] Never require users to recall information they've already provided

---

## Principle 37: Transparency Through Preview

**The Insight:** Show the resulting state before execution for any destructive or costly action. Users should see consequences, not surprises.

**Pattern:** Show "New Balance" after a transfer before confirming. Preview the result of a delete action. Preview the final price before checkout.

### Implementation Checklist
- [ ] For payments/transfers: show resulting balance before confirm
- [ ] For deletes: show what will be removed before confirm
- [ ] For subscriptions: show exact charge before commit
- [ ] Never let the first time users see the result be AFTER the action

---

## Principle 38: System Feedback — Make Selections Feel Alive

**The Insight:** Users need satisfying feedback that their input was registered. Never leave them guessing.

**Pattern:** Distinct selected states — larger element, color change, bold text, animation. Dynamic feedback (emoji + text changing on selection) adds delight.

### Implementation Checklist
- [ ] Every selection/tap has visual feedback (color, scale, animation)
- [ ] Selected state is clearly distinguishable from unselected
- [ ] Feedback is immediate (no lag)
- [ ] Use animation judiciously — enhance, don't distract

---

# Part 5: Design Trends (2026)

> Trends come and go. Apply them when they serve function, not just aesthetics.

## Trend 1: Animated 3D Models
- Interactive product showcases (rotate, zoom, inspect from all angles)
- **Apply:** WebGL/Three.js for product pages. Prioritize interaction over passive viewing.

## Trend 2: Custom Cursors
- Cursors become branded design elements that guide users and highlight key elements
- **Apply:** For interactive elements only — cursor changes should communicate meaning.

## Trend 3: Scroll-Based Animations
- Scrolling becomes cinematic storytelling — each scroll reveals new narrative elements
- **Apply:** Product narratives and landing pages. Map content reveal to scroll position.

## Trend 4: Neon Mists / Glowing Colors
- Soft glowing effects for CTAs and focal points — aesthetics fused with behavioral guidance
- **Apply:** Sparingly for CTAs on dark backgrounds. Test contrast ratios.

## Trend 5: Reimagined Minimalism
- Clean lines, limited palettes, purposeful whitespace — every element earns its place
- **Apply:** Audit decorative elements. Remove anything that doesn't serve function.

## Trend 6: Huge Typography
- Text as the primary visual — oversized words replace traditional imagery
- **Apply:** Hero sections. Pair with minimal imagery. Ensure readability at all viewports.

---

# Quick Reference: Design Checklists

## Conversion Screen Checklist

### Before CTA
- [ ] Does the headline ask an EASY question?
- [ ] Is there a clear trial/timeline?
- [ ] Are objections addressed pre-emptively?
- [ ] Is the product visualized in context (not decorative)?
- [ ] Is pricing specific (no ranges)?
- [ ] Are there social proof + urgency signals?
- [ ] Is there aspirational copy?

### The CTA Button
- [ ] Uses action word, not commitment word
- [ ] Includes specificity ("2 taps", "30 seconds")
- [ ] Uses ownership language ("my trial")
- [ ] Reflects outcome, not transaction

### After CTA (Reassurance)
- [ ] Shows what happens next (timeline)
- [ ] Transparency about charges
- [ ] Easy cancellation visible
- [ ] Trust signals (shields, badges)

## Bottom Navigation Checklist
- [ ] 3-5 tabs (max 6)
- [ ] 44×44px minimum tap targets
- [ ] CTA button in center
- [ ] Active state has 2+ visual changes
- [ ] One consistent icon style
- [ ] Text labels included (unless power-user app)
- [ ] Separated from main content (border/shadow/color)
- [ ] Neutral color palette (save bright for main content)
- [ ] Respects safe area / home indicator
- [ ] Micro-interactions on tap and tab switch

## Ecommerce Product Page Checklist
- [ ] Status badge above product title (halo effect)
- [ ] Contextual lifestyle imagery (not isolated product)
- [ ] Specific numbers (4.9★, 221 reviews)
- [ ] Social proof with urgency ("500+ sold this week")
- [ ] Visual swatches replace dropdowns
- [ ] Selection cards with pre-highlighted recommended option
- [ ] Progressive disclosure for bundle upselling
- [ ] Domain-specific trust badges
- [ ] Aspirational CTA copy

## Form & Input Checklist
- [ ] Selection chips over free-text where options are predictable
- [ ] Input method matches frequency (sliders for one-time, fields for daily)
- [ ] Primary fields visually dominant, secondary fields tucked away
- [ ] Result preview before destructive/costly actions
- [ ] F-pattern alignment for LTR languages
- [ ] Recognition cues (avatars, names) for critical actions

## Empty State Checklist
- [ ] Friendly reassurance message
- [ ] Illustration or visual
- [ ] Suggested next steps
- [ ] Primary CTA button
- [ ] Feels warm, not broken

---

## Anti-Patterns to Avoid

| Anti-Pattern | Why It Fails | Fix |
|---|---|---|
| Feature-list paywall | Asks "is this worth it?" too early | Timeline-based free trial explanation |
| Price ranges | Creates mental negotiation | Fixed price per option |
| Decorative hero images | Doesn't show what user gets | Real product screenshots in context |
| "Subscribe" CTA | Commitment weight scares users | "Start" / "Try" / "Explore" |
| Vague time promises | Creates uncertainty | Specific numbers ("2 taps", "23 min") |
| Hiding cancellation info | Creates distrust | Proactive transparency |
| Abstract dates | Feels like a calendar | Day names + duration badges |
| No total price | Hidden fee anxiety | Show total upfront |
| Corporate language on CTA | Feels distant | First-person ownership language |
| Generic trust badges | Users expect them | Domain-specific, illustrated badges |
| Isolated product photos | Can't visualize ownership | Lifestyle/contextual imagery |
| Dropdowns for options | Hidden choices = effort | Visual swatches |
| Equal radio buttons | No guidance toward best value | Selection cards with highlighted option |
| Too many nav tabs | Choice paralysis, smaller targets | 3-5 tabs max |
| Identical active/inactive nav | Can't tell where you are | 2+ visual changes for active state |
| Nav merged with content | Looks broken, accidental swipes | Border, shadow, or color separation |
| Notification badge abuse | Fatigue, ignored | Sparingly, essential notifications only |
| Round numbers for ratings | Feels fake/estimated | Specific decimals (4.8★, 4.9★) |
| Blank search state | Dead end, no guidance | Pre-fill with recent/popular/personal |
| Text dump for tracking | Stressful, no reassurance | Visual timeline + human courier info |
| Dead-end empty states | Feels broken, no path forward | Friendly message + illustration + CTA |
| Free-text for predictable inputs | Slow, error-prone | Selection chips with "Other" fallback |
| Sliders for daily data entry | Infuriating repetition | Text fields/steppers for frequent input |
| No selection feedback | Users guess if input registered | Immediate visual + animation feedback |
| Recall-dependent interfaces | Cognitive overload | Show avatars, names, recent history |
| Surprise results after action | Anxiety, distrust | Preview consequences before confirm |
| Same treatment for all users | Doesn't serve anyone | Personalize by maturity level |

---

## Sources

- **Video 1:** "The UX Psychology Behind Apps People Can't Stop Using" — 6 behavioral psychology principles
- **Video 2:** "Top 3 UX/UI Redesigns That Make You Design Like a Pro" — real A/B test data on paywalls, ride-hailing, bookings
- **Video 3:** "Ecommerce Page Redesign: UX/UI Tips to 3.5x Conversion" — 10 ecommerce conversion patterns
- **Video 4:** "How to Design a Great Bottom Mobile Navigation Bar" — 18 bottom nav design tips
- **Video 5:** "The Shortest UX/UI Design Course" — design thinking framework + UX/UI fundamentals
- **Video 6:** "Top 5 UX/UI Design Tips (Part 1)" — visual hierarchy, soft shadows, product image optimization
- **Video 7:** "Top 5 UX/UI Design Tips (Part 2)" — cards over lists, thumb zone, empty states, visual cues
- **Video 8:** "Top 5 Advanced UX/UI Design Tips (Part 3)" — personalization, smart search, order tracking, input methods
- **Video 9:** "Junior to Senior UX/UI Designer" — F-pattern, emotional design, recognition over recall, system feedback
- **Video 10:** "UI Design Trends Everyone Is Talking About" — 3D models, custom cursors, scroll animations, minimalism
- **Key concepts:** Transparency bias, goal gradient effect, loss aversion, contrast effect, IKEA effect, smart defaults, halo effect, social proof anchoring, progressive disclosure, Jakob's Law, F-pattern scanning, recognition over recall, thumb zone design, WCAG contrast ratios
