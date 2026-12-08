#!/usr/bin/env python3
"""Move each cask in Casks/ to the latest GitHub release of the app it installs.

    python3 .github/scripts/bump_casks.py [--dry-run] [cask ...]

A cask qualifies when its url is a GitHub release download whose tag is
v#{version}. The latest release (drafts and pre-releases excluded) gives the
new version; the asset is downloaded to compute its sha256. A url with
#{arch} needs `arch arm: "...", intel: "..."` and `sha256 arm: ..., intel:
...`; both assets are downloaded and both digests replaced. Prints one line
per bumped cask and writes the list to $GITHUB_OUTPUT as `bumped`, so the
workflow can name them in the commit. Set GITHUB_TOKEN to raise the API rate
limit; public repos need nothing else.
"""
import hashlib
import json
import os
import re
import sys
import urllib.request

CASKS = os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))), 'Casks')
URL_RE = re.compile(r'url "https://github\.com/([^/"]+)/([^/"]+)/releases/download/v#\{version\}/([^"]+)"')
ARCH_RE = re.compile(r'^  arch arm: "([^"]+)", intel: "([^"]+)"$', re.M)
ARCH_SHA_RE = re.compile(r'^(  sha256 arm:\s+")[0-9a-f]{64}(",\n\s+intel: ")[0-9a-f]{64}(")$', re.M)


def get(url, accept='application/vnd.github+json'):
    req = urllib.request.Request(url, headers={'Accept': accept, 'User-Agent': 'homebrew-tap-bump'})
    token = os.environ.get('GITHUB_TOKEN')
    if token and url.startswith('https://api.github.com/'):
        req.add_header('Authorization', 'Bearer ' + token)
    return urllib.request.urlopen(req, timeout=120)


def sha256_of(url):
    h = hashlib.sha256()
    with get(url, accept='application/octet-stream') as r:
        for chunk in iter(lambda: r.read(1 << 20), b''):
            h.update(chunk)
    return h.hexdigest()


def bump(path, dry_run):
    with open(path, encoding='utf-8') as f:
        text = f.read()
    m = URL_RE.search(text)
    current = re.search(r'^  version "([^"]+)"$', text, re.M)
    if not m or not current:
        return None
    owner, repo, asset = m.groups()
    with get('https://api.github.com/repos/%s/%s/releases/latest' % (owner, repo)) as r:
        tag = json.load(r)['tag_name']
    if not tag.startswith('v'):
        raise SystemExit('%s: latest tag %s does not start with v' % (path, tag))
    latest = tag[1:]
    if latest == current.group(1):
        return None

    def asset_url(arch=''):
        name = asset.replace('#{version}', latest).replace('#{arch}', arch)
        return 'https://github.com/%s/%s/releases/download/%s/%s' % (owner, repo, tag, name)

    if '#{arch}' in asset:
        arches = ARCH_RE.search(text)
        if not arches or not ARCH_SHA_RE.search(text):
            raise SystemExit('%s: a #{arch} url needs arch arm:/intel: and sha256 arm:/intel:' % path)
        arm, intel = (sha256_of(asset_url(a)) for a in arches.groups())
        text = ARCH_SHA_RE.sub(lambda s: s.group(1) + arm + s.group(2) + intel + s.group(3), text, count=1)
    else:
        digest = sha256_of(asset_url())
        text = re.sub(r'^  sha256 "[0-9a-f]{64}"$', '  sha256 "%s"' % digest, text, count=1, flags=re.M)
    text = re.sub(r'^  version "[^"]+"$', '  version "%s"' % latest, text, count=1, flags=re.M)
    if not dry_run:
        with open(path, 'w', encoding='utf-8') as f:
            f.write(text)
    return '%s %s -> %s' % (os.path.basename(path)[:-3], current.group(1), latest)


def main(argv):
    dry_run = '--dry-run' in argv
    names = [a for a in argv if not a.startswith('--')]
    paths = sorted(os.path.join(CASKS, n) for n in os.listdir(CASKS) if n.endswith('.rb'))
    if names:
        paths = [p for p in paths if os.path.basename(p)[:-3] in names]
    bumped = [line for line in (bump(p, dry_run) for p in paths) if line]
    for line in bumped:
        print(line)
    if os.environ.get('GITHUB_OUTPUT'):
        with open(os.environ['GITHUB_OUTPUT'], 'a', encoding='utf-8') as f:
            f.write('bumped=%s\n' % ', '.join(bumped))


if __name__ == '__main__':
    main(sys.argv[1:])
