# Sequence Renamer - Premiere Pro Extension

CEP Extension for Adobe Premiere Pro 25.5+ that automatically renames template sequences based on the project folder or project file name.

## 📋 Features

- ✅ **Automatic mode**: Renames the sequence on extension startup (can be enabled/disabled)
- ✅ **Manual mode**: Button to trigger renaming at any time
- ✅ **Preferences saved**: Toggle state is remembered
- ✅ **Mac & Windows compatible**: Automatic handling of `/` and `\` paths
- ✅ **Premiere theme colors**: Panel colors follow the current Premiere Pro appearance
- ✅ **Release information**: Click the version badge to see the latest public release notes; the message also appears once for a new installed version when the panel is large enough.
- ✅ **Product page**: Click **By cyrilplugin.com** in the header to open the product page.

## 🎯 How it works

The extension searches for the template name configured in the panel and renames matching sequences using the selected project folder name.

**Example structure:**
```
12 01 Project Name/
├── MEDIAS/
├── ELEMENTS/
└── PROJECT/
    └── Projectname.prproj
```

The sequence will be renamed to: **"12 01 Project Name"**

## 📦 Installation

### Mac
1. Copy the `PremiereSequenceRenamer` folder to:
   ```
   ~/Library/Application Support/Adobe/CEP/extensions/
   ```

2. Enable debug mode:
   - Open Terminal
   - Run:
     ```bash
     defaults write com.adobe.CSXS.11 PlayerDebugMode 1
     ```

### Windows
1. Run `install_windows.bat`. It installs the extension for the current Windows user and does not require administrator rights.

2. To install manually, copy the `PremiereSequenceRenamer` folder to:
   ```
   %APPDATA%\Adobe\CEP\extensions\
   ```

3. Enable debug mode:
   - Open Registry Editor (regedit)
   - Navigate to: `HKEY_CURRENT_USER\Software\Adobe\CSXS.11`
   - Create a new `String` key named `PlayerDebugMode` with value `1`

### Verify installation
1. Restart Premiere Pro
2. Go to **Window > Extensions > Sequence Renamer**
3. The extension should appear

## 🚀 Usage

### Automatic mode
1. Open the extension (**Window > Extensions > Sequence Renamer**)
2. Enable the toggle **"Auto-rename at startup"**
3. Each time the extension opens, the sequence will be automatically renamed if it exists

### Manual mode
1. Open the extension
2. Click the button **"Rename sequence"**
3. A confirmation message will appear

## ⚙️ Configuration

### Template sequence name
Enter the sequence name to find in the extension settings. By default, only sequences whose entire name matches are renamed.

Enable **Replace part of sequence names** to replace the first occurrence of that text in every matching sequence. For example, with `Base` as the template name and `Project` as the folder name, `Base_1`, `Base_2`, and `Base_3` become `Project_1`, `Project_2`, and `Project_3`. Matching is case-sensitive.

### Name source
Choose **Project folder** (the default) or **Project file** in the settings. Project file mode uses the `.prproj` filename without its extension. The choice applies to both automatic and manual renaming. Save the project before renaming.

### Folder structure
When **Project folder** is selected, set **Folders to go up** in the panel: `0` uses the project file's folder, `1` its parent, and so on.

## 🐛 Troubleshooting

### Extension doesn't appear in the menu
- Check that debug mode is enabled
- Check that the folder is in the `extensions` directory
- Restart Premiere Pro

### "No project open"
- Make sure a project is open in Premiere Pro
- The project must be saved at least once

### "Template sequence not found"
- Check the template name entered in the panel and the partial replacement setting
- Uppercase, spaces, and special characters must be identical

### "Cannot extract parent folder name"
- Check that your project is in a folder structure
- The project must be at least 2 levels deep (e.g., `Parent/PROJECT/file.prproj`)

## 📝 Notes

- With partial replacement disabled, the extension only modifies sequences with the exact template name
- If no sequence matches, nothing happens
- Renaming is instant and cannot be undone (use Ctrl+Z in Premiere)
- Compatible with Premiere Pro 25.5 and later versions

## Licence

Copyright © 2026 CyrilPlugin. All rights reserved.

This plugin is proprietary software. Authorised users may use it for personal
and commercial projects, including paid client work. Sharing, redistributing,
reselling or publishing renamed or modified copies requires prior written
permission, subject to mandatory legal rights. These restrictions do not apply
to your own creative output. Third-party components keep their own licences.
See [LICENSE.txt](LICENSE.txt) for the full terms in English and French.

## Changelog
- 1.1.0 - 2026-12-09 - Choose the project file or folder name when renaming sequences, replace part of sequence names, and view release notes from the updated header.
- 1.0.6 - 2026-07-26 - The panel now follows Premiere Pro's interface colors. Windows installation works without administrator rights and reports errors clearly. Fixed macOS installer line endings for reliable installation.
- 1.0.3 - Added update system implementation.
- 1.0.2 - Added persistent settings that survive Premiere Pro version upgrades.
- 1.0.1 - Added SequenceRenamer_ prefixes to ExtendScript functions to prevent conflicts with other extensions.
