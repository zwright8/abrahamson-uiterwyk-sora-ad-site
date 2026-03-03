# Abrahamson & Uiterwyk Sora Ad Site

A static marketing site scaffold that embeds a Sora-generated ad clip for Abrahamson & Uiterwyk.

## 1) Generate the ad video (Sora)

Requirements:
- `OPENAI_API_KEY` set in your shell
- `uv` installed
- Sora access on your OpenAI account

Run:

```bash
./scripts/generate_sora_ad.sh
```

This writes:
- `assets/abrahamson-uiterwyk-ad.mp4`
- `sora/output/ad-job.json`

## 2) Launch locally

From the repo root:

```bash
python3 -m http.server 4173
```

Open: `http://localhost:4173`

## 3) Push to GitHub

```bash
git init
git add .
git commit -m "Initial Abrahamson & Uiterwyk ad site"
gh repo create abrahamson-uiterwyk-sora-ad-site --public --source=. --remote=origin --push
```
