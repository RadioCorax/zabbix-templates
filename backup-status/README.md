## Overview
monitor your backup scripts (push to offsite, bakcup databases, backup files, maintenance)
## Install
### zabbix server
- import `template_backup_status.yaml`
- set the **{$ALLOWED.HOSTS}** Macro to the host to receive data from

### monitored machine
- install `zabbix_sender`
- in backup script use zabbix_sender to send the status to the corresponding key 
```
#!/bin/bash
# example for the status of the files backup

backup /myfiles
zabbix_sender -z $zabbixServer -p 10051 -s $hostname -k backup.status.files -o "backup finished with status code $?"
```