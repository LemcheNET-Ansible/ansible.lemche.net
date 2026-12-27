Why these collections exist
===========================

The roles come from running a real network at home: servers, name services, monitoring, certificates and Kubernetes. They worked, but only there. They held names and addresses of that network, and fetched their own passwords from it.

A collection is the same work, made usable by others. Four rules follow from that:

It asks, it does not fetch
   A secret is a variable that you set. Where it comes from, such as Ansible Vault or a secrets manager, is your choice.

It has neutral defaults
   No default contains a name, an address or an account of somebody else's network.

Its results are tested
   Each role has a test that applies it and checks the result on the machine, not only that the playbook ran.

It says what is not tested
   The Status section of every README names the systems that were tested, and what was not.

When to use something else
--------------------------

There is one maintainer. If a collection that is maintained by a vendor or a larger community does what you need, prefer that one.
