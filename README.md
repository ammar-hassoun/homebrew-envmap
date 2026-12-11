# EnvMap for Homebrew

    brew tap ammar-hassoun/envmap
    brew trust ammar-hassoun/envmap
    brew install envmap

installs `emsh`, the command line for EnvMap's Privileged Access. The first
two lines are once per Mac: Homebrew loads formulae from a tap only once you
trust it. Then `brew upgrade envmap` brings each new release. Next:

    emsh login <your portal's address>

See https://github.com/ammar-hassoun/envmap/releases/download/v0.7.91/../tag/v0.7.91 and https://envmap.tech.
