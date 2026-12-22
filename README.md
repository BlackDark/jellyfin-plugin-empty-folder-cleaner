<div align="center">

# HideEmptyFolders

**A Jellyfin plugin that hides empty movie and TV show folders from your libraries.**<br>
It adds `.ignore` files to folders without video and removes them once video appears.

[![CI](https://github.com/BlackDark/jellyfin-plugin-empty-folder-cleaner/actions/workflows/ci.yml/badge.svg)](https://github.com/BlackDark/jellyfin-plugin-empty-folder-cleaner/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/BlackDark/jellyfin-plugin-empty-folder-cleaner)](https://github.com/BlackDark/jellyfin-plugin-empty-folder-cleaner/releases/latest)
[![License](https://img.shields.io/github/license/BlackDark/jellyfin-plugin-empty-folder-cleaner)](LICENSE)

</div>

## Why

Unfinished downloads and left-over folders show up in Jellyfin as entries with nothing to play.

- **Hides, never deletes**: the only files it creates or removes are `.ignore` files.
- **Season aware**: a show with video in a season folder stays visible.
- **Self-correcting**: `.ignore` is removed by the next plugin scan after video arrives; Jellyfin shows the folder after its next library scan.

## Install

In Jellyfin, add this plugin repository, install **HideEmptyFolders** and restart:

```
https://raw.githubusercontent.com/BlackDark/jellyfin-plugin-empty-folder-cleaner/refs/heads/manifests/manifest.json
```

The latest release, 1.0.0.3, is built for Jellyfin 10.9. The `master` branch targets Jellyfin 12.0 and is not released yet.

Then open **Dashboard → Plugins → HideEmptyFolders** and enter the folders to scan, one per line.

## Features

### Scanning

- **Several folders**: each direct subfolder of every configured path is checked.
- **Video search**: looks up to 5 folder levels deep and skips symbolic links below the direct subfolders. A direct subfolder that is a link is still processed.
- **Your extensions**: a comma-separated list, common video formats by default.
- **Scheduled**: runs hourly by default; change it under **Dashboard → Scheduled Tasks**.

## Troubleshooting

- **Nothing happens**: check that the scan folders exist and Jellyfin can read and write them.
- **A folder stays visible**: it contains a file with a configured video extension, or the plugin could not write `.ignore` (see the warning in the log).
- **More detail**: the plugin logs each `.ignore` file it creates or removes in the Jellyfin log.

---

<p align="center">
<a href="https://github.com/BlackDark/jellyfin-plugin-empty-folder-cleaner/issues/new">Report a bug</a> · License: <a href="LICENSE">GPL-3.0</a><br>
<sub>This plugin is not affiliated with the Jellyfin project.</sub>
</p>
