# Duskbloom website

The landing page, built with Next.js and Tailwind. Copy lives in
`app/content.ts`, so most updates are a change to that one file.

```sh
npm install
npm run dev
```

## Adding a style

The showcase is built from `STYLES` in `app/content.ts`: each style there
gets a button and its video. So, once the style is in the Mac app:

1. Add it to `STYLES`, with a one-line blurb and the palette to show it in.
2. Render its video from the app's real shader. With the app's repo beside
   this one (`../duskbloom`, or set `DUSKBLOOM_REPO`):

   ```sh
   scripts/render-showcase.sh          # renders styles that have no video yet
   ```

   Each is a 10-second seamless loop at 1728 × 1116, with a poster `.jpg`.
   `scripts/render-showcase.sh orb` renders one again; `--all` renders all.
3. Add a post to `CHANGELOG` in `app/content.ts`, newest first. A post can
   show the new style with the same video.

## Releases

The changelog is written by hand, so each release gets a short post rather
than raw commit notes. When Duskbloom or Duskbloom for GNOME ships a version, add its
post to `CHANGELOG`. Pushing to `main` deploys the site.
