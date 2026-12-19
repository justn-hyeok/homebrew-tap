# Homebrew tap

Install [ghplus](https://github.com/justn-hyeok/ghplus) for macOS or Linux.

    brew install justn-hyeok/tap/ghplus
    ghplus --help

The formula provides both `ghplus` and `ghp`. It builds a pinned pre-release snapshot from source. Follow the [checkout setup guide](https://github.com/justn-hyeok/ghplus#first-checkout) to connect an existing GitHub CLI login.

## Upgrade or remove

    brew update
    brew upgrade justn-hyeok/tap/ghplus

To remove the package, run `brew uninstall ghplus`. Local profiles and GitHub CLI sign-ins remain in place.

## Updating the formula

Pin the new source archive and SHA-256, then bump the formula version. Verify both entry points with `brew test justn-hyeok/tap/ghplus`.

[MIT license](LICENSE)
