# TODO
> **[R]** = already reserved in homer
### Done
* [x] SMTP
* [x] Encrypted Folder
* [x] File Sharing
* [x] Look into container update notifications
* [x] Set this up https://opengist.io/
* [x] Look into Papra
* [x] Look into Flatnotes
* [x] Standardize Email format and record it on a doc
* [x] Add maintenance.md for `docker image prune -a` and `sudo journalctl --vacuum-size=500M`
* [x] Local livestream for homer
* [x] Look into Linkding (bookmarks)
* [x] Look into selfhosting TOTP
* [x] Make homer balanced again
* [x] Look into Beszel (Not a viable replacement for Netdata)
* [x] NFS container
* [x] Add Suwayomi-Server to stack
* [x] Migrate gitea/gitea:1.21.11 -> gitea/gitea:latest
* [x] Look into Audiobookshelf
* [x] Look into Shelfmark
* [x] Update Immich Valkey from 8 -> 9
* [x] Look into Tsunagu (too early)
* [x] Add memory usage limits to Suwayomi-Server
* [x] Look into a CardDAV server
* [x] Retire Opengist
* [x] Look into MCP servers
* [x] Generalize network share names
---
### Backup
* [ ] Add a minimal backup solution for small important files.
* [ ] Evaluate cheap backup: Encrypted Gdrive, BuddyBackup, Pi-Zero with USB storage. **[R]**
  * [ ] Look into Rclone
  * [ ] Look into Restic
  * [ ] Look into Kopia
### Services
* [ ] Look into Paperless-ngx **[R]**
* [ ] Look into a music requests container **[R]**
* [ ] Look into WatchYourLAN and NetAlertX **[R]**
* [ ] Redeploy it-tools again **[R]**
* [ ] Guest homepage **[R]** (Either edit classic: https://startpages.github.io/startpages/start_page_2-tayumpee/ or use https://github.com/gethomepage/homepage)
* [ ] Look into Healthchecks.io
* [ ] Look into Vaultwarden
* [ ] Look into SearXNG
* [ ] Look into Uptime Kuma (monitoring project sites)
* [ ] Look into CI/CD
* [ ] Replace Netdata
  * [ ] Find and deploy a new viable primary monitoring service
  * [ ] Move Netdata to be used as a secondary
* [ ] Integrate this: https://github.com/Tecnativa/docker-socket-proxy
* [ ] Integrate container spin up & spin down
* [ ] Look into Archivebox
* [ ] Service for Public ip change notifications
* [ ] Container that restarts LanguageTool every 24hrs
* [ ] Pick a grocery container (Grocy, Koffan, KitchenOwl, Mealie, Tandoor Recipes)
* [ ] Look into romM
* [ ] Look into gitwatch
* [ ] Look into getting a working dedicated flaresolverr or byparr for suwayomi & shelfmark
* [ ] Add memory usage limits to containers that have poor garbage collection.
* [ ] Look into Stalwart
* [ ] Look into Logseq OG again, DB version, and fork: https://github.com/yshalsager/logseq-selfhost 
* [ ] Look into ArchiSteamFarm
* [ ] Fix non-available overlapping IPv4 addresses when too many containers are deployed
    * Grouping multiple services in a single compose file helps lower the number.
    * Having single service and deployed compose file directories would be a good idea.
* [ ] Look for management solutions for services on new machines (bare-metal and QEMU/KVM based)
    * Server hostname may have to change.
* [ ] Look into Continuwuity and Tuwunel (SSL needed for Android, like FluffyChat)
* [ ] Look into Sable
* [ ] Look into Paseo
* [ ] Look into litellm
* [ ] Retire Flatnotes-Enhanced
* [ ] Look into Memos again.
### DNS
* [ ] Look into DNS nonsense (Recursive DNS and DoT/DoH), Technitium DNS, Pi-hole **[R]** (reserved in homer under Pi-hole)
  * [ ] Look into setting a `*server.home.arpa` hostname
### Scripts
* [ ] Update `/scripts/tree.py` to be more descriptive: ports, volumes, etc...
---
### Docs
* [x] Move entire documentation to a dedicated docs project site using Vitepress
  * [ ] Completely redo `/docs/0_build.md`
  * [ ] Completely redo `/stack/README.md`
    * [ ] Add benchmarks and results
  * [ ] Completely redo all email docs
  * [ ] Self Generating Changelog (git-cliff)
  * [ ] Keep a map crisscross directories (smb & nfs4 -> smb-share:ro)
  #### Event: Immich stack update created memory starvation scenario (7/30/2026)
  * [ ] Document soft recovery solutions properly in case the memory starvation event experienced today occurs again.
    * [ ] Under high load or memory starvation, authentication may need to take longer, and exceed the `LoginGraceTime` inside `/etc/ssh/sshd_config`, closing the connection before login. You can raise the interval or if you're already in this situation, you can attempt brute force: `while ! ssh -p 5522 admin@192.168.1.200; do sleep 2; done`. The interval was shorted at the beginning for hardening purposes, clearly needs to be updated since the trade-off is poor. Brute force may not work at all and require manual login. `LoginGraceTime` should be raised.
    * [ ] If docker commands becomes unresponsive due to memory starvation and are unable to kill high memory containers, you can use `top` to find the PID of a container, then use: `sudo kill -9 <PID>`, making it possible to reclaim memory.
    * [ ] Swap was disabled for performance reasons, but enabling it leniently (`vm.swappiness=5`) could have avoided manual intervention.
