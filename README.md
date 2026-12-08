# GEB Power Desk: Cloud Workshop

A small, made-up consumer portal for an electricity board, used to learn Azure step by step.

> Training demo only. Not an official website. All data is made up.

## Day 1: The portal keeps going down

Host the GEB Power Desk website in Azure, two ways:

| Way | What it is | Folder |
|---|---|---|
| Virtual Machine (IaaS) | A Linux server you rent; you install the web server | `day1/site` + `day1/scripts/setup-vm.sh` |
| Web App (PaaS) | Azure App Service; Azure runs the server for you | `day1/site` |

## Get the code

```bash
git clone https://github.com/harunraseed/geb-power-desk.git
```

## Folder map

```
day1/
  site/                 The website (HTML + CSS)
    index.html          Home page
    tariff.html         Sample tariff slabs
    outages.html        Sample outage notices
    contact.html        Helpline page
    css/style.css       Styles
  scripts/
    setup-vm.sh         Installs nginx on the VM and copies the website
```
