# Homebrew tap

Install [ghplus](https://github.com/justn-hyeok/ghplus) for macOS or Linux.

    brew install justn-hyeok/tap/ghplus
    ghplus --help

The formula provides both `ghplus` and `ghp`. It builds the tagged release from source. Follow the [checkout setup guide](https://github.com/justn-hyeok/ghplus#first-checkout) to connect an existing GitHub CLI login.

## Upgrade or remove

    brew update
    brew upgrade justn-hyeok/tap/ghplus

To remove the package, run `brew uninstall ghplus`. Local profiles and GitHub CLI sign-ins remain in place.

## Updating the formula

[Sync ghplus](https://github.com/justn-hyeok/homebrew-tap/actions/workflows/ghplus.yml) checks GitHub's latest stable release at minutes 17 and 47 each hour. GitHub may delay scheduled runs. Use **Run workflow** on main for an immediate check.

The job checks the tagged source version, computes the archive SHA-256 and commits only the formula when the version increases. It uses this repository's built-in GitHub token. Pushes that change the automation run a preview only.

To preview locally, run `python3 .github/update.py` in a clean checkout and inspect `git diff -- Formula/ghplus.rb`. After upgrading, verify both entry points with `brew test justn-hyeok/tap/ghplus`.

[MIT license](LICENSE)
