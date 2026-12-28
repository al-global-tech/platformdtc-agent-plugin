<p align="center"><img src="assets/icon.png" width="96" height="96" alt="PlatformDTC"></p>

# PlatformDTC for your AI

Run your real PlatformDTC store from the AI you already use: Claude Code, Cursor, Claude or
ChatGPT. Ask in plain words and it does the work in your store.

- **Products and stock**: add and edit products, prices, photos, collections, stock and purchase orders.
- **Orders and customers**: look up orders, change items, ship, handle returns, answer support tickets.
- **Marketing**: email and SMS campaigns, flows, discounts, ads on Facebook, Google and TikTok.
- **Numbers**: sales, profit, ads and subscriptions, the same as your Analytics.
- **Your storefront**: edit and preview your theme, pages, menus and blog.

No plan fee and no setup fee: 2.9% + $0.30 per card sale, plus 1.5% for cards issued in
another country, 1% for a different currency and 0.5% on subscription orders. A $25 order costs $1.03, $50 costs $1.75,
$200 costs $6.10. Shopify Basic is the same 2.9% + $0.30 plus a plan fee on top ($39 a month in the US, $29 billed yearly; $25/$19 in some markets). Full rates:
https://platformdtc.com/pricing

This plugin adds two things to your AI:

1. **The PlatformDTC connection** (`https://api.platformdtc.com/mcp`). Your AI signs in with your
   PlatformDTC account in the browser. You pick the store and approve what it may do. You never
   paste a key.
2. **The PlatformDTC skill**: short instructions that teach your AI how PlatformDTC works and how
   to ask before it changes anything.

## Install

### Claude Code

```bash
claude plugin marketplace add PSA-Team-source/platformdtc-agent-plugin
claude plugin install platformdtc@platformdtc
```

Or inside Claude Code: `/plugin marketplace add PSA-Team-source/platformdtc-agent-plugin`, then
`/plugin install platformdtc@platformdtc`.

Start a new session, run `/mcp`, choose **platformdtc** and sign in. Approve in your browser and
pick the store. Then say, for example, *"How did my store do this week?"*

### Cursor

**One click (connection only):**
[Add PlatformDTC to Cursor](https://cursor.com/install-mcp?name=platformdtc&config=eyJ1cmwiOiJodHRwczovL2FwaS5wbGF0Zm9ybWR0Yy5jb20vbWNwIn0=)

**The whole plugin (connection and skill):**

```bash
git clone https://github.com/PSA-Team-source/platformdtc-agent-plugin ~/.cursor/plugins/local/platformdtc
```

Then run **Developer: Reload Window**. Cursor asks you to sign in to PlatformDTC the first time it
connects. Approve and pick the store.

### Claude (web and desktop app)

1. Open **Customize → Connectors** and click **Add custom connector**.
2. Name it **PlatformDTC** and paste `https://api.platformdtc.com/mcp`. Click **Add**.
3. Click **Connect**, sign in, pick the store and approve.

### ChatGPT

1. In ChatGPT on the web, open **Settings → Security and login** and turn on **Developer mode**.
2. Go to [chatgpt.com/plugins](https://chatgpt.com/plugins), select **+**, then **Add custom MCP server**.
3. Paste `https://api.platformdtc.com/mcp`, set Authentication to **OAuth** and click **Create**.
4. Sign in, pick the store and approve.

### Any other AI

Tell it: **"Read https://platformdtc.com/SKILL.md"**. It sends you a sign-in link, you approve,
and you paste the code it shows back into the chat.

## What waits for your OK

Every action is a real change to your live store, so the risky ones wait for you:

- **Money.** Refunds, charges, turning ads on or raising their budget, new discounts and gift
  cards happen only after your yes.
- **Your customers.** Campaigns, flows, support replies and any email or text to a customer happen
  only after your yes.
- **Going live.** Publishing your store or theme happens only after your yes.

Your AI shows you exactly what it will do first. Most of these wait in
**[Agents → Approvals](https://platformdtc.com/agents/connect?section=approvals)**, and you get
an email when something is waiting. A request you don't answer in 3 days expires and is
not done. Every change your AI makes is listed in **Agents → Activity**, and many can be undone.
You can disconnect an AI at any time under **Agents → Connect an AI**.

## Details

- Full guide: [Connect your own AI agent](https://docs.platformdtc.com/agents/connect-your-own-agent)
- Listed in the official MCP Registry as
  [com.platformdtc/store](https://registry.modelcontextprotocol.io/v0.1/servers/com.platformdtc%2Fstore/versions/latest)
- The skill in `skills/platformdtc/SKILL.md` is a copy of
  [platformdtc.com/skills/platformdtc/SKILL.md](https://platformdtc.com/skills/platformdtc/SKILL.md).
  Don't edit it here; run `scripts/sync-skill.sh` to refresh it.
- [Privacy policy](https://platformdtc.com/privacy-policy) ·
  [Terms](https://platformdtc.com/terms-conditions) ·
  [Report a problem](https://github.com/PSA-Team-source/platformdtc-agent-plugin/issues)

## License

[MIT](LICENSE)
