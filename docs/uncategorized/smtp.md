# 💌 Email Guidelines

This is to ensure we have a static point of reference when managing our mail systems independently of a provider or an implemention. These standards are expected to stay in place and are currently used in [Mailpit](../stack/deployed/mailpit/email-services-with-mailpit.md)

## Current Values
```yml
mailbox:  <username> or <label>
sub_domain: <service_name> # derived from container_name from docker compose for now, since all services are containerized
root_domain: server.home.arpa
```

## Email Address Format

All internal addresses will use either use two forms: 

- User Accounts: `<mailbox>@<root_domain>`
    - `<mailbox>` A unique username
- Service Accounts: `<label>@noreply.<sub_domain>.<root_domain>`
    - `<label>` Type of mail this service will send. Leave as 'service' for generic. 

## Outside the root domain

If a Service Account needs to send mail addressed outside the root domain, it will be relayed to `smtp.gmail.com` which will then handle that transfer under the Gmail domain. Mail may be marked as spam.

`service@noreply.service.server.home.arpa` -> `smtp.gmail.com` -> `<server_gmail_user@gmail.com>` -> `user@kindle.com`

All mail addressed outside the root domain will use the same Gmail address. Original sender is stored in the `X-Original-From` header.

## Service Account Overrides Examples
| X-Original-From | From |
| :--- | :--- |
| `Your eBook <ebook@noreply.calibre-web-automated.server.home.arpa>` | `Your eBook <your_gmail_user@gmail.com>` |
| `Your eBook <ebook@noreply.audiobookshelf.server.home.arpa>` | `Your eBook <your_gmail_user@gmail.com>` |