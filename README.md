# Ectowyy Local Manifest

Local manifest and setup configuration for building custom ROMs for **CMF Phone 1 (`tetris`)** — supporting both standard (`Tetris.xml`) and NRG (`Tetris-nrg.xml`) configurations.

---

## 📋 Available Manifests & Branches

| Variant | Codename | Manifest File | Description |
| :--- | :--- | :--- | :--- |
| **Standard** | `tetris` | `Tetris.xml` | Standard configuration with GitHub remotes |
| **NRG Variant** | `tetris` | `Tetris-nrg.xml` | Local-only configuration (**No GitHub remote**) |

* **Supported Branches:** `lineage-24.0`, `lineage-23.2`
* **Repository:** [ectowy/local_manifest](https://github.com/ectowy/local_manifest)

---

## 🚀 Usage

Navigate to your ROM source root directory and run the `curl` command matching your target branch and manifest variant:

### `lineage-24.0`

**Standard (`Tetris.xml`):**
```bash
mkdir -p .repo/local_manifests && curl -L [https://raw.githubusercontent.com/ectowy/local_manifest/lineage-24.0/Tetris.xml](https://raw.githubusercontent.com/ectowy/local_manifest/lineage-24.0/Tetris.xml) -o .repo/local_manifests/Tetris.xml
```

**NRG Variant (`Tetris-nrg.xml`) — No GitHub Remote:**
```bash
mkdir -p .repo/local_manifests && curl -L [https://raw.githubusercontent.com/ectowy/local_manifest/lineage-24.0/Tetris-nrg.xml](https://raw.githubusercontent.com/ectowy/local_manifest/lineage-24.0/Tetris-nrg.xml) -o .repo/local_manifests/Tetris-nrg.xml
```

---

### `lineage-23.2`

**Standard (`Tetris.xml`):**
```bash
mkdir -p .repo/local_manifests && curl -L [https://raw.githubusercontent.com/ectowy/local_manifest/lineage-23.2/Tetris.xml](https://raw.githubusercontent.com/ectowy/local_manifest/lineage-23.2/Tetris.xml) -o .repo/local_manifests/Tetris.xml
```

**NRG Variant (`Tetris-nrg.xml`) — No GitHub Remote:**
```bash
mkdir -p .repo/local_manifests && curl -L [https://raw.githubusercontent.com/ectowy/local_manifest/lineage-23.2/Tetris-nrg.xml](https://raw.githubusercontent.com/ectowy/local_manifest/lineage-23.2/Tetris-nrg.xml) -o .repo/local_manifests/Tetris-nrg.xml
```

---

## 🔄 Sync Sources

Once your chosen manifest file is in place, sync the repositories:

```bash
repo sync -c -j$(nproc --all)
```

---

## ⚠️ Notes
* **About NRG (`Tetris-nrg.xml`):** This variant does **not** define a GitHub remote (`no-remote` / local setup). Make sure any required local repositories are already present or manually placed in their expected paths before syncing/building.
* **Do not keep both `Tetris.xml` and `Tetris-nrg.xml` inside `.repo/local_manifests/` at the same time**, as overlapping `<project>` paths will cause `repo sync` conflicts.
* Ensure your ROM source manifest branch matches the selected local manifest branch (`lineage-24.0` or `lineage-23.2`).
