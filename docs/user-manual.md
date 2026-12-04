# HDLWave user manual

Create and edit Unicode timing diagrams beside their source in desktop VS Code 1.85.0 or newer. The visible text contains the complete diagram, without hidden metadata. Use is subject to the [End User License Agreement](../LICENCE).

## Contents

- [Install](#install)
- [Supported files](#supported-files)
- [Start a diagram](#start-a-diagram)
- [Edit signals, clocks, buses, headers and annotations](#edit)
- [Save and reload](#save-and-reload)
- [Settings and view controls](#settings-and-view-controls)
- [Troubleshooting](#troubleshooting)

## Install

Download `hdlwave-<version>.vsix` from [GitHub Releases](https://github.com/sconwayaus/HDLWave/releases). In VS Code, run **Extensions: Install from VSIX...**, select the downloaded file, and reload if prompted. No separate Node.js installation is required.

For Unicode source diagrams on Windows, use **Consolas** or **Cascadia Mono** as VS Code's `editor.fontFamily`. Both preserve the character grid in the tested glyph set. Courier New and Lucida Console can fall back to differently sized glyphs for dashed lines and time breaks, causing visible misalignment. The graphical editor draws waveform geometry independently of the source font.

## Supported files

| Language | Extensions | Container |
| --- | --- | --- |
| SystemVerilog / Verilog | `.sv`, `.svh`, `.v`, `.vh`, `.svi`, `.vp` | `//` or starred block comments |
| VHDL | `.vhd`, `.vhdl` | `--` comments |
| C | `.c`, `.h` | `//` or starred block comments |
| C++ | `.cpp`, `.cc`, `.cxx`, `.hpp`, `.hh`, `.hxx` | `//` or starred block comments |
| Java | `.java` | `//` or starred block comments |
| JavaScript | `.js` | `//` or starred block comments |
| TypeScript | `.ts`, `.mts`, `.cts` | `//` or starred block comments |
| Python | `.py` | `#` comments |
| Tcl | `.tcl` | Top-level `#` comments |
| Markdown | `.md` | Dedicated `hdlwave` code fence |
| Plain text | `.txt` | Bare markers and diagram rows |

Comments and plain text use `@hdlwave-begin` and `@hdlwave-end` on their own lines with the corresponding comment prefix. Markdown uses the opening and closing fence as its delimiters, with bare Unicode rows inside and no additional markers.

Insert uses line comments for programming languages. Existing starred comments retain their `/*` / `*/` wrapper and leading `*` on save. CodeLens, opening, synchronization and conflict handling use the same container rules. Tcl insertion requires a top-level script location; Markdown insertion requires a location outside other fences with at most three leading spaces.

## Start a diagram

In any supported file (listed above), right-click and choose **Documentation... → Insert HDLWave**. A 20-column example appears with a clock, write-enable pulse, data bus and annotation. Blank lines are replaced in place; otherwise the diagram is inserted above the current line. Source indentation and line endings are preserved.

To insert the example as a snippet, type `hdlwave` on its own line and select the **hdlwave** suggestion, or run **Insert Snippet** and choose **Insert HDLWave**. VS Code selects the snippet by the current language mode. If a file opens in a different mode, select the matching language in the status bar or use the right-click command.

Click **Edit HDLWave** above an existing begin marker. You can also run **HDLWave: Edit HDLWave**, or press Ctrl+Alt+W (Cmd+Alt+W on macOS). Outside a block, a picker selects among multiple diagrams. Enable `editor.codeLens` if the links above markers are hidden.

```systemverilog
// @hdlwave-begin
//
// @hdlwave-end
```

An empty block starts an empty 20-column canvas. Damaged diagrams load the recoverable signals, restoring trailing spaces and extending short signals with their last value. An undetermined final transition extends as X. A visible report lists repairs and discarded source lines; **Save recovered diagram** replaces only the selected block when requested. If no signals survive, errors appear above **Start new diagram @N**, where N is the begin-marker line. For older ruler-based diagrams, recreate the diagram using the editor. Open the [reference example](../examples/example.sv), [state/clock example](../examples/m3.sv), [bus example](../examples/m4.sv) or [mixed-height example](../examples/layouts.sv) to explore.

## Edit

The **?** button opens task-based help. **Select** chooses signals, sections, transitions, headers and annotations without editing their data.

The toolbar provides direct **Select, Toggle, High, Low, Z, ?, X, Note** and **Break** buttons. The active mode is highlighted; arrow keys move between mode buttons and Enter activates one. The right-click **Mode** submenu ticks the same mode and stays synchronized with the toolbar. Open it with a click, hover or Right Arrow; Left Arrow returns to the main menu and Escape closes it.

To deselect everything, click empty canvas space in **Select** mode or press **Escape** with the canvas focused. Escape cancels an active drag or unapplied annotation draft first; a second Escape clears selection. Selection stays empty through host updates and view changes. These actions do not change the diagram or its undo history.

Transition dragging is enabled in **Select** mode only by default. Enable **HDLWave: Drag Transitions In Edit Modes** (`hdlwave.dragTransitionsInEditModes`) in VS Code Settings to allow it in other modes. Changes apply immediately to the open panel. With the setting off, clicking a transition uses the active editing tool.

- **Add** creates a signal, bus or header. Signals and buses insert below the selected line; headers insert above the selected signal. No selection appends. New signals default to two rows; buses default to three. Double-click a name, or press F2, to edit name, type and height together. New signals start low and buses at `0`. Source labels need no `[clock]` or `[bus]` tags; buses are inferred from their waveform geometry. Legacy tags remain readable and are removed on save.
- Choose **Toggle** or **High / Low / Z / ? / X**, then click a waveform. Each change lasts until the next transition. Toggle requires a binary bit/clock state. All positions snap to integer character cells. Drag a transition to move it; Delete removes the selected transition. Edits that would lose data or create unrepresentable text are rejected.
- The clock generator stays directly below the toolbar and enables for any single-bit signal and disables for buses or no selection. Select a signal, set Period, Phase, Duty %, Initial state and Cycles, then **Generate**. This replaces that signal's manual edits with ordinary editable transitions. Cycle buttons change the requested count; generate to apply it. Generator settings are temporary and are not inferred when reopening a diagram.
- In **Select** mode, double-click a bus value to edit its section. Enter inserts a line; Ctrl/Cmd+Enter saves. Text may be empty; otherwise it uses non-empty printable ASCII lines without surrounding whitespace. Each line must fit each visible fragment; capacity appears in the dialog. Bus height allows `height - 2` text lines. Exact Z, ? and X are special values. With a bus selected, **Toggle** becomes **Transition**: click to split a section, keeping its left value and clearing the right. Transition and state tools apply immediately on each click, including rapid consecutive clicks; double-click value editing uses Select mode.
- Select a signal to reveal its left grip, then drag the grip to reorder signals, or a header's grip to move it independently. Headers use printable ASCII and one header per boundary; titles must fit before the first break at intermediate/end positions. Headers can remain after the final signal. Double-click/F2 edits a selected header; Delete removes it.
- **Note** mode places a marker on the canvas. Plain numbered Segoe UI descriptions sit directly below the waveform in the same scrolling area. Click text to edit in place; Enter adds a line and Ctrl/Cmd+Enter finishes. Valid text commits after a 500 ms pause or blur. Escape exits editing and discards unapplied text; invalid drafts remain editable. Clicking a description number selects and locates its marker. Drag markers across events to move them; numbering follows position and text stays with its marker. Delete removes the selected marker.
- **Break** inserts a boundary before the clicked visible step. Drag the break to move it. Breaks represent unspecified elapsed time, preserve all visible positions and repeat unchanged bus values on both sides. Values, headers and annotation numbers must still fit. Break-centre annotations follow their break. Click a break to select it in any mode, then use Delete, Backspace or the Delete button to remove it and attached annotations in one undoable edit.
- Drag the green end boundary to resize. Growth extends final states; shrinking cannot discard transitions, values or markers. **Ctrl + mouse wheel**, zoom buttons, **Fit** and scrolling change the view without changing time positions. Click the zoom percentage to reset to 100%. Signal names stay visible while scrolling horizontally. Deselecting hides signal grips and leaves no canvas focus border. Independent **Ruler** and **Grid** checkboxes control column numbers and dotted grid points; neither is written to source.

Annotation descriptions stay in place while the waveform scrolls horizontally. **Ruler** uses major numbered ticks and minor ticks appropriate to the zoom. Invalid marker moves highlight both the dragged marker and colliding markers red, without an X.

Annotation text may be empty. Empty descriptions save as a bare number such as `1.`; missing descriptions restore with empty text without shifting later notes. Import removes surrounding spaces from description lines while preserving internal spacing and explicit line breaks.

**Note line limit** in the top toolbar defaults to 120 characters, including source indentation, the current comment prefix and the note number. Preview and source saves wrap note text at spaces, splitting overlong words when necessary and retaining explicit newlines. The setting applies to the current panel; waveform rows are unaffected. Reopening saved source reads wrapped continuation lines as explicit newlines.

Choose **Export… → SVG (vector)** or **PNG…** beside Save to export the complete diagram and numbered annotations on white, without ruler, grid, selections or editing guides. Export uses a fixed base scale independent of zoom and scrolling. PNG provides a scale slider, percentage and linked pixel dimensions, plus the calculated file size before exporting. Its maximum is 600%, 16 million pixels or 16,384 pixels per side, whichever limits the diagram. Finish annotation edits first, then choose a destination in the VS Code save dialog. Export leaves diagram source and undo history unchanged. SVG text uses local fonts; appearance may vary slightly between viewers.

For printable documentation screenshots, enable **White background**, turn off **Grid**, **Ruler** and **Guides**, and deselect. These view options leave source text and timing data unchanged.

Dragging previews the edit and commits one history step on release. Escape or pointer cancellation restores the original. Right-click for context actions. Ctrl/Cmd+Z undoes; Ctrl/Cmd+Shift+Z or Ctrl+Y redoes. Text fields retain their native shortcuts. On the canvas, arrow keys select signals/edges, Alt+Up/Down reorders, Enter edits a selected bus section and Shift+F10 opens its context menu.

## Save and reload

Validated edits, undo/redo and note wrapping automatically update only the selected block in the source editor buffer. Save that source document to persist it to disk. Markers, indentation, line endings, other diagrams and surrounding RTL are preserved. Source edits are undoable, and panel history remains available after synchronization. Annotation drafts sync once committed and validated; invalid drafts stay in the panel. **Save** or Ctrl/Cmd+S in the panel retries pending writes or resolves source conflicts. Recovered diagrams disable editing until you accept them with the single **Save recovered diagram** button in the lower-right error box, or fix the listed errors in source and return focus to the Webview. The footer explains this choice; a failed recovery write keeps editing locked.

Surrounding source edits move the tracked block. After editing a diagram in source, return focus to the Webview to reload it automatically from the current buffer, including unsaved text. Reloading resets the panel's undo/redo history to the new source version. Surrounding edits and changes to other blocks preserve panel history. Pending panel edits or annotation drafts prevent automatic reload; external block changes pause automatic synchronization without opening a dialog. **Reload** reads the latest contents and asks before discarding pending panel edits/drafts. When both source and panel changed, saving offers **Reload source**, **Overwrite diagram** or cancellation. Further source changes during the choice abort the write. Changed/deleted markers require reopening the block; uncommented source inside a block cannot be overwritten.

One panel is open per VS Code window. All open/edit entry points focus that panel and retain its selected block and unsaved work. Closing with unsynchronized edits or annotation drafts asks whether to **Update code**, **Discard edits**, or **Cancel**. Discard affects pending panel changes; already synchronized edits remain in the source buffer. Update code validates pending note text and updates the selected block in the editor buffer using the normal conflict checks; save the source document to persist it to disk. Synchronized panels close without a prompt, even when the source document still needs saving to disk. VS Code destroys a normal Webview before notifying the extension, so Cancel or a failed update recreates the panel with its model, history, note limit and annotation drafts retained. Canvas selection/zoom and unapplied Add/Edit dialog fields reset. This recovery is in memory during normal panel closing; save before restarting or quitting VS Code. Canonical source has no trailing whitespace. Trimming line ends preserves non-empty diagram length and alignment; keep blank waveform rows as bare `//` comments because row count preserves signal heights. Empty diagrams may reset their original length to 20 cells on reload, expanded for visible decorations. Internal spaces and row order remain significant; general reformatting can invalidate diagrams.


## Settings and view controls

| Setting or control | Default and effect |
| --- | --- |
| `hdlwave.dragTransitionsInEditModes` | VS Code resource setting, false. Enables edge dragging outside Select mode; applies immediately. |
| `editor.codeLens` | VS Code setting controlling the Edit HDLWave links above recognised blocks. |
| Note line limit | Per-panel integer from 20 to 10000, default 120; wraps annotation source and preview including indentation, native prefix and note number. |
| Ruler, Grid, White background, Guides | View controls; leave model data and Unicode output unchanged. Guides hides grips/end boundary while retaining selection and temporary drag guides. |
| Zoom / Fit | View controls; Ctrl+mouse wheel zooms, clicking the percentage resets to 100%. |

Per-panel preferences and generator inputs are not stored as source metadata.

## Troubleshooting

| Symptom | Action |
| --- | --- |
| Source waveform rows or time breaks do not align | On Windows, select Consolas or Cascadia Mono for `editor.fontFamily`. A monospace font can still use differently sized fallback glyphs for Unicode drawing characters. |
| No Edit HDLWave link | Enable `editor.codeLens`, check the supported file type and delimiters, or use the command palette. |
| Another diagram opens | Close the existing panel first; each window retains one panel and its selected block. |
| Recovered diagram is locked | Inspect repairs/discarded lines. Use Save recovered diagram to accept, or fix source and return focus to the panel. Failed writes keep the lock. |
| Source changes are not applied automatically | Finish annotation drafts and resolve validation errors. Save retries failed writes; Save/Reload resolves external source changes. Save the source document separately to persist to disk. |
| A move or shorter diagram is rejected | Keep states, bus text fragments, headers and marker numbers representable without collisions. Increase available width/height or move the obstruction first. |
| Diagram changes after trimming | Keep internal spaces and blank waveform rows. Trimming line ends is supported; an empty canvas may reload at 20 cells or enough for visible decorations. |
| Legacy source fails to parse | Recreate older ruler-based diagrams using the editor; legacy clock/bus name tags are still accepted. |
| SVG text differs in another viewer | SVG uses local fonts; inspect the target viewer or export PNG for raster output. |

For help, report a problem through [GitHub Issues](https://github.com/sconwayaus/HDLWave/issues).
