# Homebrew tap for MCLE

[MCLE](https://github.com/sangmeshcp/MCLE) is a local emulator for AWS, Azure, Google Cloud,
OCI and IBM Cloud.

```sh
brew tap sangmeshcp/mcle
brew install mcle
mcle start
```

`sangmeshcp/mcle` is this repository: Homebrew leaves out the `homebrew-` prefix. In one line:
`brew install sangmeshcp/mcle/mcle`.

Works on macOS and Linux (x86_64 and arm64).

`Formula/mcle.rb` is generated from the latest stable MCLE release, so don't edit it here. The
`update` workflow checks for a new release every day and installs it before committing. To update
at once, run that workflow by hand from the Actions tab. Report problems in the
[MCLE repository](https://github.com/sangmeshcp/MCLE/issues).
