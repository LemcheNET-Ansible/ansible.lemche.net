"""Sphinx settings. The theme and the extension are the ones docs.ansible.com uses."""
project = "LemcheNET Ansible"
copyright = "Valdemar Lemche"  # pylint: disable=redefined-builtin
html_title = "LemcheNET Ansible collections"
html_short_title = html_title

extensions = ["sphinx.ext.intersphinx", "sphinx_antsibull_ext"]
exclude_patterns = ["_static"]
intersphinx_mapping = {
    "python": ("https://docs.python.org/3/", None),
    "ansible_devel": ("https://docs.ansible.com/projects/ansible/devel/", None),
}
default_role = "any"
nitpicky = True
highlight_language = "YAML+Jinja"
pygments_style = "ansible"

html_theme = "sphinx_ansible_theme"
html_static_path = ["_static"]
html_css_files = ["lemchenet-ansible.css"]
# Not html_logo and html_favicon: the theme gets their paths wrong on pages in subfolders.
html_context = {"logo": "favicon.svg", "favicon": "favicon.svg"}
html_show_sphinx = False
html_copy_source = False
html_use_index = False
html_use_modindex = False
html_baseurl = "https://ansible.lemche.net/"
# No advertising or tracking.
html_theme_options = {
    "show_extranav": False,
    "show_rtd_ethical_ads": False,
    "satellite_tracking": False,
    "topbar_links": {
        "GitHub": "https://github.com/LemcheNET-Ansible",
        "Lemche.NET": "https://lemche.net",
        "Ansible documentation": "https://docs.ansible.com/",
    },
}
