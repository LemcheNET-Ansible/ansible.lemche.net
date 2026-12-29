# ansible.lemche.net

The website of [LemcheNET-Ansible](https://github.com/LemcheNET-Ansible): why the collections exist, what there is, how to use it, and the documentation of every published role, module and filter. It is built with [antsibull-docs](https://docs.ansible.com/projects/antsibull-docs/) and the theme of docs.ansible.com, so the pages look like those of any other collection.

| Path | What |
| :-- | :-- |
| `docs/` | The pages written by hand, and the Sphinx settings |
| `collections.txt` | The collections to document, with their versions. They come from their release tags on GitHub, so only one with a public repository can be on the site |
| `tools/build` | Builds the site |
| `tools/check-site` | Fails on a broken link inside the site, or on a file loaded from another host |
| `requirements/` | The pinned Python packages |

## Change it

```bash
make build check   # what is published
make serve         # show it on http://localhost:18417
make preview CLONES="../lemchenet.system"   # with the committed files of a local clone
```

Set `WORK=/some/folder` in the environment to put the output elsewhere than `.work/`.

A preview can hold unpublished work. Never publish it: the workflow only builds what is in `collections.txt`.

After a release, change the version in `collections.txt` in a pull request, and update `docs/what.rst`.

## Publish

A push to `main` builds the site and publishes it with GitHub Pages, when the repository is public. `ansible.lemche.net` is a `CNAME` record to `lemchenet-ansible.github.io`.

To update the Python packages, edit `requirements/build.in`, then:

```bash
uv pip compile --universal --generate-hashes --python-version 3.13 requirements/build.in -o requirements/build.txt
```

## Status

Tested on 27 December 2026 with Python 3.14: the site without collections, and a preview with `lemchenet.system` and `lemchenet.edgeos`. The site is published with GitHub Pages. On 29 December 2026: the site with `lemchenet.edgeos` 3.1.0, `lemchenet.system` 0.3.1 and `lemchenet.identity` 0.2.0 from their release tags.

## Licence

GPL-3.0-or-later. See [LICENSE](LICENSE).
