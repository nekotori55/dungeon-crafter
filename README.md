# dungeon-crafter

## Building
### Nix:
  - for linux-x64: `nix build github:nekotori55/dungeon-crafter`
  - cross-compile for windows: `nix build github:nekotori55/dungeon-crafter#windows`
  - cross-compile for windows (with deps): `nix build github:nekotori55/dungeon-crafter#windows-contained`
  - cross-compile for windows (packed in a zip with deps): `nix build github:nekotori55/dungeon-crafter#windows-zip`

or instead of writing github:nekotori55/dungeon-crafter
  - clone the project and use `nix build <project-path>` (or `nix build <project-path>#windows` for windows)

## Running
### Linux+Nix/NixOS:
  see *Building*, but use `nix run ...` instead of `nix build`


