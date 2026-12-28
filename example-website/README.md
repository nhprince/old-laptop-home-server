# Sample website

A small, responsive static HTML/CSS/JavaScript page used in the home-server walkthrough.

## Files

- `index.html` — page content and semantic markup.
- `styles.css` — responsive dark UI with yellow accents.
- `script.js` — a tiny show/hide interaction.

There is no build tool, framework, dependency install, database, or environment file.

## Preview locally

Open `index.html` in a modern browser, or serve the folder with any simple local static server.

## Deploy

Create a **Static HTML Site** in CloudPanel, then upload these three files directly into the site's document root. Do not upload the enclosing `example-website` directory as an extra nested folder.

The exact server path is shown in CloudPanel. The default guide example is:

~~~text
/home/SITE_USER/htdocs/YOUR_DOMAIN/
~~~

Follow [the deployment chapter](../docs/06-deploy-static-site.md).

## Customize

Change the headline, repository link, project facts and colors to fit your own server. The green ONLINE indicator is a static visual label, not a live health monitor.