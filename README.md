# empty-folders

Find and remove empty folder trees left behind by uninstallers, extractions and old projects.

Lists every folder that has no files anywhere inside it. With `--delete` it removes them deepest-first, after asking once.

## Usage

```
empty-folders "D:\Projects"
empty-folders "D:\Projects" --delete
```

## Notes

- A folder that only contains other empty folders counts as empty.
- Hidden and system files count as files, so folders with a desktop.ini are kept.

## Install

Download `empty-folders.cmd` (or clone the repo) and run it from a terminal. Put it in a folder that is on your PATH to call it from anywhere. Windows 10 and 11, nothing else to install.

---

Part of a set of small Windows tools. More on [my profile](https://github.com/VwcDev). MIT licensed.
