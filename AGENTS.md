# AGENTS.md

Heartwood is an organic drum synthesizer and sequencer plugin in Odin, built on the Lindalë framework. See `SPEC.md` for the idea and goals.

## What agents may touch

**Hand-written only. Never edit:**

- `SPEC.md`
- DSP: sound generation, variation, and anything else that produces or shapes audio
- Sequencer: pattern generation, timing, and MIDI triggering

For these, agents may read, explain, and review. Describe problems and ideas in words. Do not write the code, in files or in chat.

**Agents may write:**

- UI
- Parameter tables, state, and presets
- Tests, including tests of hand-written code
- Build files and plugin glue

If a task crosses the line or it is unclear which side it falls on, stop and ask.

## Build

Run `sh build.sh <mode> [flags]` (`build.bat` on Windows). The first line of `lindale_collection.txt` is the path to the lindale checkout.

- `hotbuild` - rebuild only the hot-reloadable DLL. Use this during dev.
- `build` - full VST3 plugin + hot DLL, then symlinks into the system VST3 folder.
- `check` - `odin check` this plugin.
- `standalone` - build the standalone executable from `standalone/`.
- `unlink` - remove the link from the system VST3 folder.

Flags: `-release` (else `-debug`), `-no-hot`.

Plugin code lives in `src/`, the VST3 entry in `vst3/`, and the plugin's identity in `plugin.ini`. Import the framework through the collection, e.g. `import "lindale:sdk"`. Do not edit the lindale checkout unless asked.

## Style

- Tabs, not spaces.
- This is Odin, not C or Go.
- Prefer extending existing files over creating new ones.
- No `@(private)` or `@(private="file")`. Prefix internal procs and globals with `_`, but not data types.
- No space-padded vertical alignment. One space between tokens.
- Route allocations through `HostContext`'s allocators, not the default. `persistent_allocator` survives hot reloads, `session_allocator` is freed on hot reload, `frame_allocator` is cleared per frame (controller) or per process call (processor).
- Almost never add comments. Only document something tricky or non-obvious, in simple language. `// TODO:` for incomplete work.
- ASCII only in code.

## Working principles

- **Think before coding.** State assumptions. Surface ambiguity instead of silently picking an interpretation.
- **Simplicity first.** Write the minimum code that solves the problem. No speculative abstractions or unrequested features.
- **Surgical changes.** Touch only what the task requires, and match the surrounding style. Only remove code your changes orphaned.
