# Personal OSER lab

On macOS, unzip, enter this directory and run these once.

```sh
git init
make setup
git add .gitignore Makefile README.md current study
git commit -m "Start my systems lab"
```

If you already cloned your personal repository, just run `make setup`.

## Daily use

Run these from the lab root. Each opens one original Markdown file in your regular editor (`$EDITOR`, default `nvim`). Set `EDITOR=nvim ./study` to override it for one launch. Use a single executable name or path.

```sh
./study                       # resume
./study next                  # move the bookmark forward and open
./study prev                  # go back
./study 02-text/02a.md        # jump by curriculum-relative path
```

The editor starts in the matching personal folder. For example, on lesson 01a, `:pwd` in Neovim should end in `projects/01-unix-tools`. Use `:e say.c` or open the file yourself in a second terminal. Keep the lesson unchanged. Your calling shell stays at the lab root.

The one-line file `current` records your place. It changes when you navigate. Save it alongside your own files. For example, after writing say.c and moving to the next lesson, run these from the root.

```sh
git add current projects/01-unix-tools/say.c
git status
git commit -m "01a: implement say"
```

Add your other files as needed. Keep generated binaries in a build/ directory. To back up to an empty personal GitHub repo, set its URL once with `git remote add origin YOUR_REPO_URL` and run `git push -u origin HEAD`. After that use `git push`.

## Curriculum

The ignored oser/ directory is a separate [OSER](https://github.com/sampsn/oser) sparse clone. Run `make sync` for upstream updates. The launcher reads the [roadmap](oser/curriculum/README.md) and each project README in order, including optional exercises and finals. See [study paths](oser/curriculum/study-paths.md) for suggested detours. Use a direct jump to skip ahead or recover from a renamed lesson. Your lab keeps your code, notes and bookmark. Edits inside oser/ stay outside your personal history.
