## Overview
monitor the expiry date of your lets encrypt certificats with automatic LLD detection of new certificats 
## Install
### zabbix server
- import `template_lets_encrypt_cert_check.yaml`

### monitored machine
- copy `certs.conf` to: `/etc/zabbix/zabbix_agent2.d/`
- copy `certcollect.sh`and `getdate.sh` to:  `/usr/lib/zabbix/externalscripts/`
- set the right permissions:

```
# chown :zabbix /etc/letsencrypt/archive
# chmod 750 /etc/letsencrypt/archive
``` 
