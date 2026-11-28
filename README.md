# Rustamov Agency Internal Traffic Link

A Google Tag Manager variable template that marks your own visits as internal traffic without an IP list.

Open any page of your site once with `?internal_traffic=1`, and the browser is marked with a first-party cookie. From then on the variable returns `internal` in that browser. Open a page with `?internal_traffic=0` to remove the mark.

It works for remote teams, phones, VPNs and changing IP addresses, where IP rules in GA4 miss visits.

## Setup

1. Add the template to your container from the Community Template Gallery.
2. Create a variable of this type. Keep the defaults or change them:
   - **Value for marked browsers**: `internal` (GA4 internal traffic rules use this value by default).
   - **Keep the mark for (days)**: 1 to 400.
   - **Renew the mark on every visit**: on.
3. In your Google tag (GA4), add the configuration parameter `traffic_type` with this variable as its value.
4. In GA4, open **Admin → Data filters**. The default **Internal Traffic** filter excludes events where `traffic_type` is `internal`. Check it in the **Testing** state first, then switch it to **Active**. Data excluded by an active filter can't be recovered.
5. On every browser and phone you use, open `https://your-site.com/?internal_traffic=1` once.

To see your site as a normal visitor again, open `https://your-site.com/?internal_traffic=0`.

## How it works

| Situation | What the variable does | Returns |
|---|---|---|
| URL has `internal_traffic=1` | Sets the cookie `internal_traffic=1` | The configured value |
| URL has `internal_traffic=0` | Deletes the cookie | Nothing (`undefined`) |
| Cookie `internal_traffic=1` exists | Renews it if renewal is on | The configured value |
| No cookie | Nothing | Nothing (`undefined`) |

The cookie is written with `domain: auto`, `path: /`, `SameSite=Lax` and `Secure`, so it is shared by subdomains and needs HTTPS.

## Limits

- Browsers cap cookie lifetime. Chrome keeps cookies for up to 400 days. Safari keeps cookies set by scripts for 7 days, so renewal on every visit matters there.
- Clearing cookies, private windows and other browsers need the link again.
- The variable only labels traffic. Other tags (ad pixels, chat widgets) still fire unless you also use the variable in their trigger conditions.
- The cookie stores only `1`. It holds no personal data and is set only when someone opens the special link.

## Permissions

- Reads the URL query key `internal_traffic`.
- Reads and writes the first-party cookie `internal_traffic`.

## Support

Report bugs in [Issues](../../issues).

Made by [Rustamov Agency](https://rustamovagency.com).

## License

Apache 2.0. See [LICENSE](LICENSE).
