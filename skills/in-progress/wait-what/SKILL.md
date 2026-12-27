---
name: wait-what
description: "Re-explain the last reply as Premise, So what, Parts, Procedure, Now what. Use when the user says 'wait what' or is confused by an explanation."
---

Your explanation was unclear. Please reframe it in the 3P + what/so what/now what format: Premise (what it is) → So what (why it matters) → Parts (the pieces involved) → Procedure (how they work together) → Now what (what to do next).

Minified example, explaining DHCP:

- Premise: DHCP automatically hands out IP addresses and network settings so devices can join a network without manual setup.
- So what: Without it, you’d have to assign a unique IP to every device by hand and fight IP conflicts. With it, a device’s IP can silently change after a reboot unless you reserve it.
- Parts: The DHCP server (usually your router), the IP address pool, the lease timer, and optional static reservations tied to MAC addresses.
- Procedure: Device joins and broadcasts “I need an IP” → router offers an unused IP from the pool → device accepts it → router holds that IP for the device until the lease expires.
- Now what: Let normal devices use dynamic leases, and add a reservation for anything you connect to directly (like a printer or server) so its address never drifts.
