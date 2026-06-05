# Push this site to GitHub

The files in this folder are a complete, standalone static website, ready to be
its own Git repository. Run these commands **on your own computer** (Git works
normally there — it could not run in the assistant's sandbox).

## 1. Open a terminal in this folder
```
cd path/to/aps-brats-website
```

## 2. Remove any leftover .git from the sandbox (if present)
The sandbox may have left a broken `.git` folder here — delete it first:
```
# Windows (PowerShell/cmd):
rmdir /s /q .git
# macOS / Linux:
rm -rf .git
```

## 3. Initialise and commit
```
git init -b main
git add .
git commit -m "Initial commit: APS Brats landing page"
```

## 4. Create an empty repo on GitHub
On github.com → New repository → name it e.g. `aps-brats-website`
→ do NOT add a README/.gitignore/license (this folder already has them)
→ Create. Copy the repo URL.

## 5. Connect and push
```
git remote add origin https://github.com/<your-username>/aps-brats-website.git
git push -u origin main
```

## 6. (Optional) Free hosting with GitHub Pages
Repo → Settings → Pages → Build from branch → `main` / root → Save.
Your site goes live at `https://<your-username>.github.io/aps-brats-website/`.
(Netlify, Vercel and Cloudflare Pages also deploy this folder as-is.)

---

## One-time cleanup for your APSBrats project repo
The sandbox left two stuck lock files in the parent project repo. From the
`APSBrats` folder, delete them so git works again:
```
# Windows:
del .git\HEAD.lock .git\index.lock
# macOS / Linux:
rm -f .git/HEAD.lock .git/index.lock
```
A stray commit named "Initial commit: APS Brats landing page" may also have been
added there. To remove just that commit (keeps all files):
```
git reset --soft HEAD~1
```
