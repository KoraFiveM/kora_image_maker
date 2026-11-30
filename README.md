# kora_image_maker

Photo and cinematic video studio for the Kora framework: capture vehicles, peds and props and post the result to Discord.

## Features

- `/image_maker` (admin only, checked through `kora_core`) opens the studio UI.
- Photo and video capture with a green-room backdrop (`client/capture.lua`, `client/greenRoom.lua`).
- Posts captures to a Discord webhook (the URL is validated server-side; a test message can be sent).
- Client diagnostics are mirrored to the server log for admins.

## Requirements

- `kora_lib`
- `kora_core`

## Installation

1. Install with the [Kora installer](https://github.com/KoraFiveM/kora-installer) or the [txAdmin recipe](https://github.com/KoraFiveM/txAdminRecipe) (the normal path), or copy this folder into your `resources` directory.
2. Start `kora_lib` and `kora_core` first, then `kora_image_maker`.
3. Add `ensure kora_image_maker` to your `server.cfg` if you are not using the installer.

## Configuration

The studio and the Discord webhook are configured in the UI. Debug output is off by default.

## Licence

GPL-3.0, see [LICENSE](LICENSE).
