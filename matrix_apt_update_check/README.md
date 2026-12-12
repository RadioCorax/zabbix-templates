## Overview
monitor for new apt updates of matrix synapse packages  
based on: [https://github.com/theranger/zabbix-apt](https://github.com/theranger/zabbix-apt)
## Install
### zabbix server
- import `template_matrix_update.yaml`

### monitored machine
- copy `matrix-updates.conf` to: `/etc/zabbix/zabbix_agent2.d/`
- make sure to run a periodic `apt update` for example via unattended-upgrades