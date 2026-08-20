# mugambi.co.ke Hugo site

This is the isolated Hugo migration of the recovered Ghost site. It contains 34 published posts, the published About page, the six public tags, and all recovered images. The Ghost installation and the existing generated Pages checkout are not modified.

## Local preview

The site and GitHub Actions workflow are pinned to Hugo `0.165.0` extended.

Local installation verified on 2026-08-20: Homebrew Hugo `0.165.0+extended+withdeploy`.

```sh
hugo version
hugo server --buildDrafts=false
```

Open `http://localhost:1313/`.

## Production build

```sh
hugo --minify --panicOnWarning
./scripts/validate.sh public
```

GitHub Actions builds and deploys the site to GitHub Pages. The production hostname is preserved by `static/CNAME` and the build's explicit `https://mugambi.co.ke/` base URL.

## Homebrew ownership repair

If `brew install hugo` reports that `/opt/homebrew` is not writable, repair the existing Homebrew ownership from an administrator terminal, then install Hugo:

```sh
sudo chown -R "$(whoami)":admin /opt/homebrew "$HOME/Library/Caches/Homebrew" "$HOME/Library/Logs/Homebrew"
sudo chmod -R u+rwX /opt/homebrew "$HOME/Library/Caches/Homebrew" "$HOME/Library/Logs/Homebrew"
brew install hugo
```

Do not deploy until `hugo version` reports `v0.165.0` and validation passes.
