# Publishing a release

The files are built elsewhere and copied into `ca/counties/` whole. A tag publishes them.

1. Copy a fresh build into `ca/counties/`, then read `git diff --stat` to see which counties changed.
2. Commit the copy on its own.
3. Tag the next version with a line naming what changed. Versions count up (`v1`, `v2`), never dates:

   ```bash
   git tag -a v2 -m "Fresno and Kern: December precinct lines"
   ```

4. Push `main` and the tag:

   ```bash
   git push origin main v2
   ```

   The tag runs `.github/workflows/release.yml`, which builds a zip for each county and creates the release, with
   the tag's line and the counties that changed as its notes.
5. Check the release page, and download one county's zip from `releases/latest/download/`.

Tag only when files really change: every commit stays in git history, while release zips don't.

## Trying it locally

- `bin/zips.sh` builds `dist/`: a zip for each county, `ca-all.zip` and `SHA256SUMS`. Unchanged files give a zip with
  the same bytes, which is how a county's checksum stays the same from one release to the next.
- `bin/notes.sh v2` prints the notes the release would get, once the tag exists.
