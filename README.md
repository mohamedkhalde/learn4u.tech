# learn4u.tech

Static website with practical ELV & ICT articles, hosted on GitHub Pages.

## Upload to GitHub (Windows, one command)
1. Install Git: https://git-scm.com and sign in to GitHub.
2. Create an **empty** repository on GitHub named `learn4u.tech` (no README).
3. Open PowerShell in this folder and run:
   ```
   .\deploy.ps1 -User YOUR_GITHUB_USERNAME
   ```

## Turn on GitHub Pages
Repository → **Settings → Pages** → Source: *Deploy from a branch* → Branch: `main` / `(root)` → Save.
The `CNAME` file already sets the custom domain to `learn4u.tech`.

## Point the domain (at your domain registrar's DNS)
| Type  | Host | Value |
|-------|------|-------|
| A     | @    | 185.199.108.153 |
| A     | @    | 185.199.109.153 |
| A     | @    | 185.199.110.153 |
| A     | @    | 185.199.111.153 |
| CNAME | www  | YOUR_GITHUB_USERNAME.github.io |

After DNS propagates, tick **Enforce HTTPS** in Settings → Pages.

## Add a new article
Copy any file in `/articles`, edit the title and content, then add a card for it to `index.html` and `articles.html`. Commit and push:
```
git add . ; git commit -m "New article" ; git push
```
