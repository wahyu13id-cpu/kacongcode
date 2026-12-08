import { resolveChannel } from "./utils"

const arg = process.argv[2]

const channel = arg === "dev" || arg === "beta" || arg === "prod" ? arg : resolveChannel()

const appId =
  channel === "prod"
    ? "ai.kacongcode.desktop"
    : channel === "beta"
      ? "ai.kacongcode.desktop.beta"
      : "ai.kacongcode.desktop.dev"

const productName =
  channel === "prod" || channel === "local"
    ? "KacongCode"
    : `KacongCode ${channel.charAt(0).toUpperCase() + channel.slice(1)}`

const summary = `Open source AI coding app${channel === "dev" || channel === "beta" ? ` (${channel})` : ""}`

const xml = `<?xml version="1.0" encoding="UTF-8"?>
<component type="desktop-application">
  <id>${appId}</id>

  <metadata_license>CC0-1.0</metadata_license>
  <project_license>MIT</project_license>

  <name>${productName}</name>
  <summary>${summary}</summary>

  <developer id="io.github.kacongcode">
    <name>KacongCode</name>
  </developer>

  <description>
    <p>
      KacongCode is an open source AI coding app built on OpenCode. It helps you
      write and run code with the AI model and provider you choose.
    </p>
  </description>

  <launchable type="desktop-id">${appId}.desktop</launchable>

  <content_rating type="oars-1.1" />

  <url type="bugtracker">https://github.com/wahyu13id-cpu/kacongcode/issues</url>
  <url type="homepage">https://github.com/wahyu13id-cpu/kacongcode</url>
  <url type="vcs-browser">https://github.com/wahyu13id-cpu/kacongcode</url>

  <screenshots>
    <screenshot type="default">
      <image>https://raw.githubusercontent.com/wahyu13id-cpu/kacongcode/main/packages/web/src/assets/lander/screenshot.png</image>
    </screenshot>
  </screenshots>
</component>
`

await Bun.write(`resources/${appId}.metainfo.xml`, xml)

console.log(`Generated metainfo for ${channel} at resources/${appId}.metainfo.xml`)
