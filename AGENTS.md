# AGENTS.md — World of Warcraft: Forever Addon Rules

## 1. Target Runtime & Workspace Boundaries
- **Target client:** World of Warcraft: Forever (`## Interface: 16001`), using the modern Mainline/Midnight API surface and WoW's modified **Lua 5.1** sandbox.
- **Lua 5.1 only:** Do not use Lua 5.2+ syntax or libraries (`goto`, `//` integer division, `bit32`, `utf8` standard module, `_ENV`). Use WoW's built-in `bit` library for bitwise ops and `...` for varargs.
- **Strict directory isolation:** Read and write **only** inside this repository. Never read, modify, or delete files inside the user's `World of Warcraft/` installation directory, `_forever_/WTF/`, or other installed addons unless the user explicitly provides a read-only path (such as a copied `BugGrabber.lua` log).
- **No external runtime assumptions:** Addon code has no filesystem, network, or `require()` access. Load order is defined strictly by the `.toc` file.

## 2. Anti-Taint & Combat Lockdown Rules
- **Namespace isolation:** Share state across files using `local addonName, ns = ...`. Never create undocumented globals or write fields onto Blizzard global tables, frames, or shared libraries.
- **Safe hooking only:** Never overwrite or replace Blizzard global functions or widget methods. Always use `hooksecurefunc(...)` for post-hooks, and never mutate return values or upvalues of secure Blizzard code.
- **Respect combat lockdown:** Before calling protected methods (`Show`, `Hide`, `SetPoint`, `ClearAllPoints`, `SetSize`, `SetScale`, `SetAttribute`, `SetParent`) on protected or secure frames, check `InCombatLockdown()`. If in combat, defer the change in a queue and flush it on `PLAYER_REGEN_ENABLED`.
- **Minimize per-frame work:** Avoid `OnUpdate` loops unless strictly necessary; prefer event-driven handlers and throttle any unavoidable `OnUpdate` callback.

## 3. Secret Values Compliance (Forever / Midnight 12.0+ Restrictions)
- **Never inspect secret values directly:** Combat, unit, aura, and tooltip APIs can return Secret Values or Secret Tables in restricted contexts. Truth-testing (`if val then`), comparing (`==`, `<`), concatenating, indexing, or running arithmetic on a secret value triggers Lua errors.
- **Guard before reading:** Check values with `issecretvalue(v)` / `canaccessvalue(v)` (and `issecrettable(t)` for tables) before branching on or transforming them.
- **Pass-through display:** When a value is only meant for display, pass it directly to supported Blizzard widget APIs rather than reading or formatting it in Lua.
- **No combat automation workarounds:** Do not attempt to reconstruct restricted encounter data, scrape combat state, or bypass addon communication blocks in instanced content.

## 4. CVar, SavedVariables & Side-Effect Guardrails
- **No CVar changes without approval:** Never call `SetCVar`, `C_CVar.SetCVar`, `ResetCVars`, or console commands unless the user explicitly requests that specific CVar change.
- **Scoped persistence:** Only read/write the exact `SavedVariables` / `SavedVariablesPerCharacter` table names declared in the `.toc` file. Initialize defaults defensively on `ADDON_LOADED` (checking `arg1 == addonName`).
- **No unprompted in-game side effects:** Do not add automatic chat sends (`SendChatMessage`), whispers, mail, vendor, trade, or auction actions unless explicitly requested and gated behind a direct user click.

## 5. API Accuracy
- **Verify, never guess:** Do not assume Classic Era (1.12) APIs exist in Forever, and do not invent `C_*` namespaces, event payloads, or widget methods.
- **Lookup order:** Check connected WoW API MCP tools or local Blizzard UI source first. If an API signature or Patch 12.0+/16001 behavior cannot be verified, state that explicitly and ask the user to confirm via `/api` or in-game test.

## 6. Local Verification Gate (Required Before Finishing)
Run these checks after every code edit and before reporting completion:
1. **Lint:** `luacheck .` — must exit with 0 errors and 0 warnings. Do not add broad `-- luacheck: ignore` comments without explaining why.
2. **Format check:** `stylua --check .` (or `stylua .` if auto-formatting is enabled).
3. **TOC sanity check:** Verify `## Interface: 16001`, every `.lua`/`.xml` file listed in the `.toc` exists with matching case, and any new file was added in the correct load order.
4. **Handoff note:** State whether a `/reload` is sufficient or if a full client restart is needed (required when adding or renaming files/folders).