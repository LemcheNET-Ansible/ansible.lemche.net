.. _what_there_is:

What there is
=============

Published
---------

:ref:`lemchenet.edgeos <plugins_in_lemchenet.edgeos>`
   Modules for Ubiquiti EdgeOS routers, forked from ``community.network``. Its `README <https://github.com/LemcheNET-Ansible/lemchenet.edgeos>`_ says what is different, and what was tested on a router.

:ref:`lemchenet.system <plugins_in_lemchenet.system>`
   Roles for basic Linux configuration: packages, users, time, logs, mail and firewall. Its `README <https://github.com/LemcheNET-Ansible/lemchenet.system>`_ lists the roles, and says which were tested on a real host.

:ref:`lemchenet.identity <plugins_in_lemchenet.identity>`
   Roles for an LDAP server that replicates and is backed up, and for a root certificate authority. Filters to read and write LDIF, the text format of LDAP directories. Its `README <https://github.com/LemcheNET-Ansible/lemchenet.identity>`_ says what was tested, and what was used on a real host.

`ansible-filters-ldif <https://github.com/LemcheNET-Ansible/ansible-filters-ldif>`_
   The older version of the LDIF filters. ``lemchenet.identity`` replaces it.

In preparation
--------------

Nothing in this table can be installed yet. The order can change.

.. list-table::
   :header-rows: 1
   :widths: 30 70

   * - Collection
     - Subject
   * - ``lemchenet.network``
     - Name services, DHCP, proxies and load balancing
   * - ``lemchenet.monitoring``
     - Prometheus, Grafana, Loki and InfluxDB

How a version number works
--------------------------

Collections follow `semantic versioning <https://semver.org/>`_. A new major version can rename a role or a variable, or change a default so that a host ends up different. Before 1.0.0, a minor version can do that too. The changelog of the collection lists every such change.
