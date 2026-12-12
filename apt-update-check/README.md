## Overview
monitor for new apt updates  
original repo: [https://github.com/theranger/zabbix-apt](https://github.com/theranger/zabbix-apt)
## Install
### zabbix server
- import `template_apt_update_check.yaml`

### monitored machine
- copy `apt.conf` to: `/etc/zabbix/zabbix_agent2.d/`
- make sure to run a periodic `apt update` for example via unattended-upgrades