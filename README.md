# HDLWave

Create and edit Unicode timing diagrams embedded in source comments, with a graphical editor beside your code.

For desktop Visual Studio Code **1.85.0 or newer**. Supports SystemVerilog, Verilog, VHDL, C, C++, Java, JavaScript, TypeScript, Python, Tcl, Markdown and plain text.

## Install

Download the latest `.vsix` from [GitHub Releases](https://github.com/sconwayaus/HDLWave/releases). In VS Code, run **Extensions: Install from VSIX...**, select the downloaded file, and reload if prompted.

## Use

Open a supported file, right-click and choose **Documentation... → Insert HDLWave**. To edit an existing diagram, use its **Edit HDLWave** link or **HDLWave: Open Timing Diagram** from the Command Palette. The keyboard shortcut is **Ctrl+Alt+W** (**Cmd+Alt+W** on macOS).

Create signals, clocks, buses and annotations; undo and redo edits; export SVG or PNG images. Validated edits update the selected diagram in the source buffer. Save the source document to keep those changes on disk.

Read the [user manual](docs/user-manual.md) and try the [examples](examples/example.sv).

## Support and licence

Report problems through [GitHub Issues](https://github.com/sconwayaus/HDLWave/issues).
Include your VS Code version, operating system, and steps to reproduce the problem.

The public extension is free to use for personal and commercial development under
the [EULA](https://github.com/sconwayaus/HDLWave/blob/main/LICENSE.md).
Third-party dependencies retain their own licences.