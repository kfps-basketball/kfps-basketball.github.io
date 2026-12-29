# 光復盃籃球邀請賽 KFPS Basketball Tournament

One repo, one GitHub Pages site, one folder per year.

| Folder  | URL                                         |
| ------- | ------------------------------------------- |
| `2026/` | https://kfps-basketball.github.io/2026/     |
| `2027/` | https://kfps-basketball.github.io/2027/     |
| `site/` | Root redirect to the latest year, and the shared `404.html` |

The repo must be named `kfps-basketball.github.io` for these URLs to work.

## Development

```bash
cd 2027
npm install
npm run dev
```

To build every year into `_site/`, as the deployment does: `./scripts/build-all.sh`

Pushing to `main` deploys all years.

## Adding a year

1. Copy the latest year's folder, e.g. `2027/` to `2028/`.
2. In the new folder, change the year in `vite.config.ts` (`base`), `src/main.tsx` (`basename`) and `index.html`.
3. Point `site/index.html` to the new year.
4. Update the content in `src/data/`, `src/pages/` and `public/`.
