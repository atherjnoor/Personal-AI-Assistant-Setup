# 🦞 OpenClaw Personal AI Assistant

A local AI assistant setup using **OpenClaw + Google Gemini + Telegram Bot** on Ubuntu Linux.

Control your local machine and chat with an AI agent directly from Telegram.

---

## 🧰 Stack

| Component | Details |
|-----------|---------|
| **OpenClaw** | v2026.3.8 — local AI gateway |
| **AI Model** | Google Gemini (`gemini-3.1-pro-preview`) |
| **Channel** | Telegram Bot (`@Atherhelp_bot`) |
| **OS** | Ubuntu 24 (Linux) |

---

## ⚡ Quick Setup

### 1. Install OpenClaw
Follow the official docs: https://docs.openclaw.ai

### 2. Get a Gemini API Key
- Go to https://aistudio.google.com/app/apikey
- Create a new API key

### 3. Get a Telegram Bot Token
- Open Telegram and message `@BotFather`
- Run `/newbot` and follow the steps
- Copy your bot token

### 4. Run the setup script
```bash
chmod +x setup.sh
./setup.sh
```

It will ask for your Gemini API key and Telegram bot token.

### 5. Start the gateway
```bash
openclaw gateway
```

### 6. Open the dashboard
```bash
openclaw dashboard
```

---

## 🔧 Manual Setup

If you prefer to set up manually:

```bash
# Add Gemini API key to environment
echo 'export GOOGLE_API_KEY="your_key_here"' >> ~/.bashrc
source ~/.bashrc

# Run interactive config wizard
openclaw configure

# Fix Telegram group policy
openclaw config set channels.telegram.groupPolicy open

# Start the gateway
openclaw gateway
```

---

## 📁 Project Structure

```
openclaw-project/
├── README.md          # This file
├── setup.sh           # Automated setup script
└── openclaw.json      # Example config (no secrets)
```

---

## ⚠️ Security Notes

- **Never commit your real `openclaw.json`** — it contains auth tokens
- **Never commit your `.bashrc`** or any file with your API key
- The `openclaw.json` in this repo is a **sanitized example only**

---

## 📚 Resources

- OpenClaw Docs: https://docs.openclaw.ai
- Telegram BotFather: https://t.me/BotFather
- Google AI Studio: https://aistudio.google.com

---

## 📜 License

MIT
