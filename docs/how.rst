How to use a collection
=======================

The examples use ``lemchenet.system``, which is not published yet. They work for every collection once it is on :ref:`the list <list_of_collections>`.

What you need
-------------

``ansible-core`` 2.20 or later on the machine you run Ansible from. The page of a collection names other requirements.

Install it
----------

Put the collection and its version in ``requirements.yml``, so that every run uses the same one:

.. code-block:: yaml

   collections:
     - name: lemchenet.system
       version: 0.1.0

.. code-block:: bash

   ansible-galaxy collection install -r requirements.yml

Use a role
----------

Always write the full name, ``<namespace>.<collection>.<role>``:

.. code-block:: yaml

   - name: Set the time servers
     hosts: all
     roles:
       - role: lemchenet.system.systemd_timesyncd_install
         vars:
           systemd_timesyncd_install_servers:
             - ntp.example.com

Every variable of a role starts with the name of the role. The page of the role lists them with their types and defaults. The same text is on your own machine:

.. code-block:: bash

   ansible-doc -t role lemchenet.system.systemd_timesyncd_install

Pass a secret
-------------

A role never fetches a secret. Set the variable from the place where you keep yours, for example from a file that Ansible Vault encrypts:

.. code-block:: yaml

   example_role_password: "{{ vault_example_role_password }}"

Get help
--------

Open an issue in the repository of the collection. Its page links to it. Report a security problem privately, as described in the `security policy <https://github.com/LemcheNET-Ansible/.github/blob/main/SECURITY.md>`_.
