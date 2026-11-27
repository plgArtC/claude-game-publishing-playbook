# Release checklist (all platforms)

## Prepare (agent)
- [ ] Read START-HERE and the upload/versions document
- [ ] Changes applied to every lane that needs them (and only those)
- [ ] Version bumped everywhere it lives; labels unique for this upload
- [ ] Packed builds launched and clicked through (full + demo, every layout)
- [ ] Demo locks checked, including back-door menus
- [ ] Android: merged manifest diffed against the last release
- [ ] Sizes and SHA-256 written into the version table
- [ ] Files delivered, SHA-256 verified on the owner's disk
- [ ] Release notes / patch notes written and translated
- [ ] Store media updated if the UI changed (screenshots, GIFs)

## Upload (owner, agent guides)
- [ ] Steam: join script → SteamPipe upload (full, then demo) → new BuildID confirmed
- [ ] Epic: upload script(s) run, secret typed by owner
- [ ] Android: AAB signed by owner

## Go live (approval gates)
- [ ] Steam: set live on default (full + demo), preview shows only expected depots
- [ ] Epic: Make active (Windows) → Live update → publish
- [ ] Google Play: release created, notes in all languages, sent for review (staged rollout for production)
- [ ] Update event / patch notes posted and linked to the build

## Verify (agent)
- [ ] Store pages load, images and languages correct
- [ ] Clients show the new version (Steam appmanifest buildid, Epic launcher, Play listing)
- [ ] Release log and START-HERE updated
- [ ] Source and scripts backed up; vault refreshed after major releases
- [ ] Reminders set for reviews and follow-ups
