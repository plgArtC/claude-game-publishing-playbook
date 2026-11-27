# SteamPipe builds

## One-time setup (human, with agent guidance)

1. Steamworks → Users & Permissions: the uploading account needs *Edit App Metadata* and *Publish App Changes To Steam*, and a phone or Steam Mobile authenticator.
2. Download the Steamworks SDK. Work inside `sdk/tools/ContentBuilder`:
   ```
   ContentBuilder/
     builder/      steamcmd.exe
     content/      game files go here (the folder's contents, not a nested folder)
     output/       Steam's logs and cache, do not edit
     scripts/      .vdf files
   ```
3. Run `builder/steamcmd.exe` once so it updates itself, then `steamcmd +login <USER>` once to pass Steam Guard. The login is cached afterwards.
4. Write `scripts/app_build_<APP_ID>.vdf` and `scripts/depot_build_<DEPOT_ID>.vdf` (templates in `templates/steam/`). Save as UTF-8 and make sure Windows did not append `.txt`.

## Each release

1. Put the new files in `content/<Game>/`. The executable must sit directly in that folder.
2. **Dry run**: add `"Preview" "1"` to the app build file and run
   `steamcmd +login <USER> +run_app_build ..\scripts\app_build_<APP_ID>.vdf +quit`.
   Nothing uploads; `output/` lists what would. Remove the line afterwards.
3. Real upload with the same command, or with the GUI "SteamPipe Build Uploader".
4. Check the log's last line for a **new** BuildID. Same number as last time = content did not change. Repack and add/refresh `BUILD_INFO.txt`.
5. Steamworks → SteamPipe → Builds → new row → branch `default` → *Preview Change* → *Set Build Live Now* (approval gate).
6. Preview must show only the expected depot(s). If an old depot reappears, someone merged with an old build. Do not publish; rebuild without merging.

## Verifying on a client

`<SteamLibrary>/steamapps/appmanifest_<APP_ID>.acf` → `buildid` and `TargetBuildID` should equal the build you set live.

## Common errors

| Symptom | Cause | Fix |
|---|---|---|
| Access denied / insufficient permission | Missing permission or security cooldown after an account change | Grant permissions; wait out the cooldown |
| Depot not found | Wrong depot ID | Copy it from SteamPipe → Depots |
| ContentRoot not found | Path typo | Relative to `scripts/`, trailing slash included |
| Files show up one folder too deep | Copied the folder instead of its contents | Executable must be at the content root |
| Same BuildID returned | Bytes unchanged | Repack; add a timestamp file |
| Game won't start after an engine change | Launch Options still point at the old exe | Installation → General → fix executable → Publish |

## Steam Cloud (Auto-Cloud) for a simple save file

Steamworks → Cloud → Auto-Cloud: root (for example `WinAppDataRoaming`), subdirectory, file pattern, recursive off, a small byte quota and file count. Save, then Publish.

## Agent note

The agent prepares packages and scripts. The human runs anything that logs in. After the human says "uploaded", ask for (or look at) the log line, then handle the Set Live step.
