# mugambi.co.ke

Josiah Mugambi's personal blog, built with Hugo and published at https://mugambi.co.ke through GitHub Pages. It was migrated from Ghost in 2026: 34 posts, the About page, the tags and all images.

## This repo is public

Anything committed here, including this file and the git history, can be read by anyone.

- Never commit secrets, private notes, unpublished drafts that aren't meant to be seen, or personal details beyond what's already on the site.
- Plans, status and working notes are kept privately, outside this repo. If a `.thrive-state` file exists here (it's gitignored), it names the private `STATE.md`: read it at the start and update it at the end of a session, committing it in its own repo.

## Layout

| Path | What |
| --- | --- |
| `content/posts/`, `content/pages/` | Posts and pages (HTML carried over from Ghost) |
| `layouts/` | Templates, including home, author, RSS and 404 |
| `static/` | Images (`static/content/images/`), CSS, fonts, `CNAME`, `robots.txt` |
| `hugo.toml` | Site settings: URLs, permalinks (`/:slug/`), tags |
| `scripts/validate.sh` | Checks the built site before deploying |
| `.github/workflows/hugo.yml` | Builds and deploys to GitHub Pages |

## Preview, check, deploy

Hugo is pinned to `0.165.0` extended, locally and in the workflow. Keep them in step.

```sh
hugo server --buildDrafts=false          # preview at http://localhost:1313/
hugo --minify --panicOnWarning           # production build into public/
./scripts/validate.sh public             # must pass before anything goes live
```

Pushing to the deploy branch named in the workflow publishes the site. Don't push to it until validation passes.

## Conventions

- Keep existing post URLs (`/:slug/`) and tag URLs working. Links elsewhere point at them.
- `public/` and `resources/_gen/` are build output and are not committed.
- Work on a branch for anything bigger than a typo, and check the preview before merging.
