# Moon Lander in Lua

The code from the Mug & Bug tutorial. Each folder is a complete, working program from the end of that chapter.

| Folder | Chapter | New ideas |
|---|---|---|
| `1-hello` | Setting up | `print` |
| `2-variables` | Variables | `local`, joining text with `..` |
| `3-decisions` | Making decisions | `while`, `tonumber`, `if`, `else` |
| `4-worlds` | Tables | tables, `for`, `ipairs` |
| `5-functions` | Functions | `function`, `return`, counting down |
| `6-guards` | Breaking it on purpose | `nil`, `or` |
| `7-fuel` | The fuel tank | keeping numbers in range |

Works with Lua 5.1 to 5.5. From inside a folder:

    lua lander.lua

Type a number and press Enter. Burning slows you down. Touch down at speed 5 or less. Press Ctrl+C to stop.

`3-decisions` to `5-functions` stop with an error if you type a word instead of a number. That's the bug chapter 6 fixes.

This runs in a terminal, not in Roblox. Roblox uses its own version of Lua, called Luau, and has no `io.write` or `io.read`.
