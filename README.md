# warehouse-storefront
The gateway to other services on my local web server

One static page, [public/index.html](public/index.html), with a card for each
service `warehouse` runs. It has no build step.

## Run it

```bash
docker compose up -d --build
```

That builds an nginx image with the page in it and serves it on port 80, so on
`warehouse` it is at http://warehouse/. See [compose.yaml](compose.yaml) for
the bind address and port settings. Run the same command again after changing
the page.

To try it on a Mac without taking port 80:

```bash
STOREFRONT_BIND=127.0.0.1 STOREFRONT_PORT=8080 docker compose up -d --build
```

## Start at boot on warehouse

[deploy/storefront.service](deploy/storefront.service) is a systemd unit that
brings the container up at boot. The install steps are at the top of the file.

## Add a service

Copy one of the `<li class="service">` blocks in the page and change its name,
description and address. Write the address with the host `warehouse`; the page
swaps in whatever host name it was loaded from, so the links work by Tailscale
name or IP address too.
