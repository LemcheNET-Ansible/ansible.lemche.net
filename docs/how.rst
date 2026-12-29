How to use a collection
=======================

The examples use ``lemchenet.edgeos`` and ``lemchenet.system``. :ref:`The list <list_of_collections>` has every published collection.

What you need
-------------

``ansible-core`` 2.20 or later on the machine you run Ansible from. The page of a collection names other requirements.

.. _how_to_install:

Install it
----------

The collections are not on Ansible Galaxy yet, so they come from their release tags on GitHub. Put the collections you want in ``requirements.yml``, with the collections they need, which their README lists. ``lemchenet.system`` needs none. Here, ``ansible.netcommon`` and ``ansible.utils`` are for ``lemchenet.edgeos``, and ``community.crypto`` is for ``lemchenet.identity``. Each has a version, so that every run uses the same one:

.. code-block:: yaml

   collections:
     - name: https://github.com/LemcheNET-Ansible/lemchenet.edgeos.git
       type: git
       version: v3.1.0
     - name: https://github.com/LemcheNET-Ansible/lemchenet.system.git
       type: git
       version: v0.3.1
     - name: https://github.com/LemcheNET-Ansible/lemchenet.identity.git
       type: git
       version: v0.2.0
     - name: https://github.com/ansible-collections/ansible.netcommon.git
       type: git
       version: v8.8.1
     - name: https://github.com/ansible-collections/ansible.utils.git
       type: git
       version: v6.1.1
     - name: https://github.com/ansible-collections/community.crypto.git
       type: git
       version: 3.6.0

.. code-block:: bash

   ansible-galaxy collection install -r requirements.yml

Use a module
------------

Always write the full name, ``<namespace>.<collection>.<module>``:

.. code-block:: yaml

   - name: Read a router
     hosts: edgerouter
     connection: ansible.netcommon.network_cli
     gather_facts: false
     vars:
       ansible_network_os: lemchenet.edgeos.edgeos
     tasks:
       - name: Show the version
         lemchenet.edgeos.edgeos_command:
           commands: [show version]

The page of the module lists its options. The same text is on your own machine:

.. code-block:: bash

   ansible-doc lemchenet.edgeos.edgeos_command

Use a role
----------

Write the full name here too. The variables go with the role:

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
