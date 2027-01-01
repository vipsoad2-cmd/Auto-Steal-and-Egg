# Auto Steal & Egg Hub

Purple, mobile-friendly Roblox UI starter for **your own Roblox experience**.

## Files
- `AutoSteal.lua` — LocalScript that creates a draggable purple UI.
- `README.md` — setup and safety notes.

## Setup in Roblox Studio
1. Open your own Roblox experience in Roblox Studio.
2. In `ReplicatedStorage`, create a Folder named `EggRemotes`.
3. Inside it, create two RemoteEvents:
   - `RequestStealEgg`
   - `RequestCollectEgg`
4. Put `AutoSteal.lua` in a `LocalScript` under `StarterPlayer > StarterPlayerScripts`.
5. Implement server-side handlers for both RemoteEvents in `ServerScriptService`.

**Important:** The included LocalScript only sends requests. Your server must validate ownership, distance, cooldowns, egg availability, and permissions before changing game state. Never trust a client to award or steal items. This starter is for a game you own; it does not automate or exploit someone else's game.
