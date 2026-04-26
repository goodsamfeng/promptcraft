# PromptCraft Launch Checklist

**Project**: PromptCraft AI Prompt Generator
**Site URL**: https://promptcraft.ai (or Vercel URL once deployed)
**Date**: 2026-04-25

---

## Phase 0: Pre-Launch (Do This Now)

### 0.1 Replace Placeholder IDs
- [ ] **Google Analytics ID**: Replace `G-XXXXXXXXXX` in index.html and prompt-library.html with your real GA4 ID
  - Get ID at: https://analytics.google.com → Admin → Data Streams → Web Stream → Measurement ID
- [ ] **Google AdSense ID**: Replace `ca-pub-XXXXXXXXXXXXXXXX` with your AdSense Publisher ID (get from adsense.google.com after approval)
- [ ] **Canonical URL**: Replace `https://promptcraft.ai/` with your actual domain in sitemap.xml and all HTML files

### 0.2 Create OG Image (Important!)
- [ ] Open https://canva.com (free)
- [ ] Create 1200x630px image
- [ ] Include: Logo, tagline "Free AI Prompt Generator", model names
- [ ] Download as PNG → name it `og-image.png`
- [ ] Upload to project root: `prompt-generator/og-image.png`
- [ ] Update all HTML files: change `og-image.svg` → `og-image.png`

### 0.3 Push to GitHub
```powershell
# Run in: C:\Users\Administrator\.qclaw\workspace-agent-66d15733\prompt-generator
cd "C:\Users\Administrator\.qclaw\workspace-agent-66d15733\prompt-generator"

git init
git add .
git commit -m "PromptCraft v1.0 - Initial launch"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/promptcraft.git
git push -u origin main
```
> ⚠️ Create the GitHub repo first at https://github.com/new before pushing!

---

## Phase 1: Deploy to Vercel (5 minutes)

1. Go to https://vercel.com
2. Click **"Sign up"** → use GitHub account
3. Click **"New Project"**
4. Find and import your `promptcraft` repo
5. Framework Preset: **"Other"** (no build needed)
6. Click **"Deploy"**
7. Wait ~30 seconds → Done! You get: `https://promptcraft-xxx.vercel.app`

### Custom Domain (Optional, ~$10/year)
1. Buy domain: https://namecheap.com or https://porkbun.com (~$10-15/year)
2. Vercel → Project → Settings → Domains → Add your domain
3. Add DNS records as shown:
   - Type: `A` | Name: `@` | Value: `76.76.21.21`
   - Type: `CNAME` | Name: `www` | Value: `cname.vercel-dns.com`
4. Wait 5-10 minutes for DNS propagation
5. Your site is now live at your custom domain!

---

## Phase 2: Google Search Console (10 minutes)

1. Go to https://search.google.com/search-console
2. Sign in with your Google account
3. Click **"Add property"** → Enter your domain
4. Verify ownership (DNS TXT record method):
   - Add a TXT record to your domain's DNS:
   - Name: `@` | Type: `TXT` | Value: `google-site-verification=XXXXXXXXXX`
5. Submit sitemap:
   - Property → Sitemaps → Enter: `sitemap.xml` → Submit
6. Request indexing:
   - URL Inspection → Enter your homepage URL → Request Indexing

---

## Phase 3: Launch on Platforms (Day of Launch)

### Product Hunt (Best: Tuesday-Thursday, 12:01 AM PT)
1. Go to https://producthunt.com/post/new
2. Select your GitHub repo or paste URL
3. **Tagline** (60 chars max): `Free AI Prompt Generator for ChatGPT, Claude & Midjourney`
4. **Description** (first sentence is critical): `Stop struggling with AI prompts. PromptCraft generates expert-level prompts for ChatGPT, Claude, Midjourney, DALL-E & Gemini in seconds — free, no signup.`
5. Add topics: AI, Productivity Tools, Developer Tools
6. Upload:
   - Thumbnail: 1270x760 PNG
   - Gallery: 3-5 screenshots of the app
7. Post at exactly 12:01 AM Pacific Time (Sunday night / Monday morning)
8. **On launch day**: Reply to EVERY comment within 5 minutes
9. Share on Twitter, LinkedIn immediately after posting
10. Thank everyone who upvotes

### Hacker News (Show HN)
1. Go to https://news.ycombinator.com/submit
2. Title: `Show HN: I built a free AI prompt generator for ChatGPT, Claude, Midjourney`
3. URL: Your deployed URL
4. Optional body text with description

### Reddit
**r/SideProject** (https://reddit.com/r/SideProject):
```
Title: I built a free AI prompt generator for ChatGPT, Claude, Midjourney

Hey r/SideProject,

Built PromptCraft - a free prompt generator for 5 AI models. No signup, 20 prompts/day free.

Tech: Pure HTML/CSS/JS, Vercel, zero backend.

Link: [YOUR_URL]

Happy to answer questions!
```

**r/ChatGPT** (https://reddit.com/r/ChatGPT):
```
Title: Built a free prompt generator for ChatGPT, Claude, and Midjourney

Hey r/ChatGPT,

Made PromptCraft to help generate better prompts without the trial-and-error. Free tier: 20 prompts/day, no signup.

Try it: [YOUR_URL]

Open to feedback!
```

**r/midjourney** (https://reddit.com/r/midjourney):
```
Title: Free prompt generator specifically for Midjourney v6 (and ChatGPT, Claude, DALL-E)

Hey everyone,

Built a tool that generates optimized Midjourney prompts with proper parameters. Has templates for portraits, landscapes, product photography, character design, etc.

Free, no signup. Includes 100+ curated prompts in the library.

Link: [YOUR_URL]
```

### Twitter/X
Post this (adapt to your style):
```
I just launched PromptCraft - a free AI prompt generator for ChatGPT, Claude, Midjourney, DALL-E & Gemini.

100+ curated prompts. No signup. Instant results.

[YOUR_URL]

#AI #ChatGPT #Midjourney #buildinpublic
```

### LinkedIn
```
Just shipped PromptCraft - a free AI prompt generator I've been building.

Generates optimized prompts for ChatGPT, Claude, Midjourney, DALL-E and Gemini based on your task description.

Free to use, no signup required.

[YOUR_URL]

Would love your feedback!
```

---

## Phase 4: Directory Submissions (Week 1)

### Submit to these (quick forms, high ROI):

1. **There's an AI for That** → https://theresanaiforthat.com/submit
2. **Futurepedia** → https://futurepedia.io/submit
3. **AI Directory** → https://aidirectory.co/submit
4. **Toolify** → https://toolify.ai/submit
5. **TopAI.tools** → https://topai.tools/submit
6. **AI Tools Valley** → https://aitoolsvalley.com
7. **AIScout** → https://aiscout.net
8. **AI Collection** → https://aicollection.com
9. **FindMyAI** → https://findmy.ai

> Tip: Most have simple submission forms (URL + description). Takes 2-3 min each.

---

## Phase 5: Monetization Timeline

### Now (Free)
- Collect traffic data via Google Analytics
- Monitor which pages get the most visits
- A/B test different headlines and descriptions

### Month 1-2: Build Traffic
- Monitor analytics weekly
- Add 2-3 more blog posts based on search terms
- Engage with users on social platforms

### Month 2-3: Apply for AdSense
- Apply at: https://www.google.com/adsense
- Need: Active site with original content, clear navigation, privacy policy
- Once approved: Uncomment AdSense code in HTML files
- Estimated revenue: $1-5/day at 1K visitors/day

### Month 4-6: Launch Premium
- Add Stripe payment (https://stripe.com)
- Implement Pro features: unlimited prompts, batch generation, custom templates
- Target: 50-100 paying users at $9/mo = $450-900/mo

### Month 6-12: Scale
- Add prompt marketplace (sell curated prompt packs)
- Team plans with shared library
- API access for developers
- Target: $2,000-5,000/mo

---

## Phase 6: Privacy Policy & Legal (Required for AdSense)

Add a `privacy.html` page to your project:

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Privacy Policy | PromptCraft</title>
  <meta name="robots" content="noindex">
  <style>
    body { font-family: system-ui; max-width: 700px; margin: 60px auto; padding: 0 20px; line-height: 1.8; color: #333; }
    h1 { font-size: 2rem; margin-bottom: 20px; }
    h2 { font-size: 1.3rem; margin-top: 30px; }
    p { margin-bottom: 15px; }
  </style>
</head>
<body>
  <h1>Privacy Policy</h1>
  <p><strong>Last updated:</strong> April 25, 2025</p>
  
  <h2>Information We Collect</h2>
  <p>We collect minimal data: prompts you generate are stored locally in your browser (localStorage) and are not sent to our servers.</p>
  
  <h2>Cookies</h2>
  <p>We use essential cookies for basic site functionality and optional analytics cookies with your consent.</p>
  
  <h2>Third-Party Services</h2>
  <p>We use Google Analytics to understand site traffic. Google may use cookies to serve ads.</p>
  
  <h2>Your Rights</h2>
  <p>You can clear your local data anytime by clearing your browser storage. Contact us for any privacy concerns.</p>
  
  <h2>Contact</h2>
  <p>Email: privacy@promptcraft.ai</p>
</body>
</html>
```

Add this page to nav and footer of all HTML files:
```html
<a href="/privacy.html">Privacy Policy</a>
```

---

## Quick Reference: File to Update

| What | Where |
|------|-------|
| GA4 ID | index.html, prompt-library.html |
| AdSense ID | index.html, prompt-library.html |
| OG Image | Replace og-image.svg with og-image.png |
| Canonical URL | All HTML files (replace promptcraft.ai) |
| Privacy Policy | Create privacy.html |
| Analytics Dashboard | https://analytics.google.com |
| AdSense Dashboard | https://adsense.google.com |

---

**Estimated time to launch: 1-2 hours**
**Expected first traffic: 24-48 hours after launch**
**You got this!** 🚀
