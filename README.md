# WinPosFiles

[![Stable](https://img.shields.io/badge/docs-stable-blue.svg)](https://Manarom.github.io/WinPosFiles.jl/stable/)
[![Dev](https://img.shields.io/badge/docs-dev-blue.svg)](https://Manarom.github.io/WinPosFiles.jl/dev/)
[![Build Status](https://github.com/Manarom/WinPosFiles.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/Manarom/WinPosFiles.jl/actions/workflows/CI.yml?query=branch%3Amain)
[![Coverage](https://codecov.io/gh/Manarom/WinPosFiles.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/Manarom/WinPosFiles.jl)


A lightweight Julia module for reading, organizing, processing, and converting multi-sensor measurement data stored in the **WinPos binary format** (`.x` and `.dat` file pairs). 

It is designed around a clean hierarchical data model to manage multi-sensor sessions, aggregate multiple runs for a single sample, and export datasets seamlessly to HDF5 or standard tabular formats.

---

## Data Hierarchy

Data is structured across three core types to reflect experimental workflows:

1. **`DataPair`**: Represents a single sensor measurement containing metadata (`name`, `xfile`, `yfile`, `project`) and data vectors (`x::Vector{Float64}`, `y::Vector{Float64}`).
2. **`WinPosProject`**: An `OrderedDict` wrapper holding multiple named `DataPair` sensors from a single measurement session.
3. **`WinPosProjectsGroup`**: A container for multiple `WinPosProject` sessions (e.g., grouping multiple runs or sessions belonging to a specific material or sample).

---

## Key Features

* **Fast Binary I/O**: Memory-mapped (`Mmap`) reading and writing of raw WinPos `.x` and `.dat` binary files (`read_winposfile`, `write_winposfile`).
* **Lazy Loading**: Load folder structures instantly without reading heavy binary payloads until `fill_data!` is called.
* **HDF5 Serialization**: Export and reload entire projects or project groups with preserved metadata and hierarchy (`export_to_hdf5`, `load_from_hdf5`), plus built-in file compaction (`repack_h5`).
* **ASCII / CSV Parsing**: Import delimited text files directly into `WinPosProjectsGroup` structures (`load_from_ascii_folder`).
* **Data Alignment & Conversion**: Synchronize sensors with differing X-axes via linear interpolation and export directly to matrices (`to_matrix`) or `Tables.jl`-compatible tables (`to_table`).
* **Plotting Ready**: Built-in `RecipesBase` recipes for quick visualization of `DataPair` and `WinPosProject` objects with `Plots.jl`.

---

## Quick Start

### 1. Loading WinPos Data
```julia
using WinPosFiles

# Load a folder (and optionally subfolders) containing .x and .dat file pairs
group = load_from_winpos_folder("path/to/measurements"; include_subfolders=true)

# Access a specific project and sensor
proj = group["session_1"]
sensor = proj["T1"]

# Populate data vectors from disk (lazy loading)
fill_data!(proj)
```

### 2. Aligning & Exporting to Matrix / Table
```julia
# Interpolate selected sensors onto a common X-axis within a specific range
mat_data = to_matrix(proj; names=("T1", "T2"), tmin=10.0, tmax=500.0)
tbl = to_table(proj; names=("T1", "T2"))
```

### 3. HDF5 Storage & Retrieval
```julia
# Save a project or entire group to HDF5
export_to_hdf5(group, "experiment_data.hdf5"; add_path_info=true)

# Load back into Julia
loaded_group = load_from_hdf5("experiment_data.hdf5")
```

### 4. Plotting (with `Plots.jl`)
```julia
using Plots

# Plot specific sensors within an X-axis window
plot(proj; selected_keys=["T1", "T2"], xmin=0.0, xmax=100.0)
```

---

##  Main Exported Functions

| Category | Functions |
| :--- | :--- |
| **Types** | `DataPair`, `WinPosProject`, `WinPosProjectsGroup` |
| **Folder Loaders** | `load_from_winpos_folder`, `load_from_ascii_folder` |
| **WinPos Binary I/O** | `read_winposfile`, `write_winposfile`, `write_to_winpos_folder` |
| **HDF5 I/O** | `export_to_hdf5`, `load_from_hdf5` |
| **Data Conversion** | `to_matrix`, `to_table` |
