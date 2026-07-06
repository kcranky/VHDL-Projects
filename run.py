from pathlib import Path
from vunit import VUnit
import sys
import os

# 1. Force the working directory to be the script's actual directory
# This guarantees relative paths work perfectly no matter who calls the script.
SCRIPT_DIR = Path(__file__).resolve().parent
os.chdir(SCRIPT_DIR)

# Initialize VUnit
vu = VUnit.from_argv(compile_builtins=False)
vu.add_vhdl_builtins()

# Create your unified library
lib = vu.add_library("lib")

# 2. Use the absolute path to scan the IP directory
ip_dir = SCRIPT_DIR / "ip"

if ip_dir.exists():
    for folder in ip_dir.iterdir():
        if folder.is_dir():
            lib.add_source_files(folder / "rtl" / "*.vhd", allow_empty=True)
            lib.add_source_files(folder / "tb" / "*.vhd", allow_empty=True)
            lib.add_source_files(folder / "*.vhd", allow_empty=True)

# Your custom compiler flags
vu.set_compile_option("ghdl.a_flags", ["-frelaxed"])
vu.set_sim_option("ghdl.elab_flags", ["-frelaxed"])

vu.main()