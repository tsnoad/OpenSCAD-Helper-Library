#!/usr/bin/env python3
"""OpenSCAD build script - finds and renders targets from .scad files"""

import json
import re
import subprocess
import sys
from pathlib import Path


def load_config():
    """Load configuration from config.json"""
    config_file = Path("config.json")
    if not config_file.exists():
        print("Error: config.json not found", file=sys.stderr)
        sys.exit(1)
    
    try:
        with open(config_file) as f:
            config = json.load(f)
    except json.JSONDecodeError as e:
        print(f"Error parsing config.json: {e}", file=sys.stderr)
        sys.exit(1)
    
    required = ["openscad_path", "target_scad_files", "render_fn"]
    for key in required:
        if key not in config:
            print(f"Error: {key} not found in config.json", file=sys.stderr)
            sys.exit(1)
    
    return config


def find_targets(scad_files):
    """Find all STL and PNG targets in the given .scad files"""
    stl_targets = []
    png_targets = []
    
    stl_pattern = re.compile(r'^\*\/\* make \'([a-zA-Z0-9_-]+)\' \*\/', re.MULTILINE)
    png_pattern = re.compile(r'^\*\/\* make image \'([a-zA-Z0-9_-]+)\' \*\/', re.MULTILINE)
    
    for scad_file in scad_files:
        path = Path(scad_file)
        if not path.exists():
            print(f"Warning: {scad_file} not found", file=sys.stderr)
            continue
        
        content = path.read_text()
        
        # Find STL targets
        for match in stl_pattern.finditer(content):
            stl_targets.append(f"{match.group(1)}.stl")
        
        # Find PNG targets
        for match in png_pattern.finditer(content):
            png_targets.append(f"{match.group(1)}.png")
    
    return stl_targets, png_targets


def find_source_file(target_name, is_png, scad_files):
    """Find which .scad file contains the marker for this target"""
    if is_png:
        pattern = re.compile(rf'^\*\/\* make image \'{re.escape(target_name)}\' \*\/', re.MULTILINE)
    else:
        pattern = re.compile(rf'^\*\/\* make \'{re.escape(target_name)}\' \*\/', re.MULTILINE)
    
    for scad_file in scad_files:
        path = Path(scad_file)
        if path.exists():
            content = path.read_text()
            if pattern.search(content):
                return scad_file
    
    return None


def generate_intermediate_scad(target_name, source_file, render_fn, is_png):
    """Generate intermediate .scad file with modifications"""
    source_path = Path(source_file)
    output_path = Path(f"{target_name}.scad")
    
    content = source_path.read_text()
    
    # Replace only the relevant make marker with !
    if is_png:
        content = re.sub(
            rf'^\*\/\* make image \'{re.escape(target_name)}\' \*\/\s*',
            '!',
            content,
            flags=re.MULTILINE
        )
    else:
        content = re.sub(
            rf'^\*\/\* make \'{re.escape(target_name)}\' \*\/\s*',
            '!',
            content,
            flags=re.MULTILINE
        )
    
    # Replace $fn value
    content = re.sub(r'^\$fn\s*=\s*[0-9]+\s*;', f'$fn = {render_fn};', content, flags=re.MULTILINE)
    
    output_path.write_text(content)
    return output_path


def render_stl(scad_file, output_file, openscad_path):
    """Render STL file using OpenSCAD"""
    cmd = [
        openscad_path,
        "--enable", "fast-csg-safer",
        "--enable", "manifold",
        "-o", output_file,
        scad_file
    ]
    
    print(f"Rendering {output_file}...")
    subprocess.run(cmd, check=True)


def render_png(scad_file, output_file, openscad_path):
    """Render PNG file using OpenSCAD"""
    cmd = [
        openscad_path,
        "--enable", "fast-csg-safer",
        "--enable", "manifold",
        "--projection", "o",
        "--render",
        # "--colorscheme=BeforeDawn",
        "--imgsize=1920,1080",
        "-o", output_file,
        scad_file
    ]
    
    print(f"Rendering {output_file}...")
    subprocess.run(cmd, check=True)


def build_target(target, scad_files, openscad_path, render_fn):
    """Build a single target (STL or PNG)"""
    target_path = Path(target)
    target_name = target_path.stem
    is_png = target.endswith('.png')
    
    # Check if target already exists and is up to date
    source_file = find_source_file(target_name, is_png, scad_files)
    if not source_file:
        print(f"Error: No source file found for target {target}", file=sys.stderr)
        return False
    
    source_path = Path(source_file)
    intermediate_scad = Path(f"{target_name}.scad")
    
    # Check if we need to rebuild
    needs_build = True
    if target_path.exists() and intermediate_scad.exists():
        target_mtime = target_path.stat().st_mtime
        source_mtime = source_path.stat().st_mtime
        if target_mtime > source_mtime:
            needs_build = False
    
    if not needs_build:
        print(f"{target} is up to date")
        return True
    
    # Generate intermediate .scad file
    scad_path = generate_intermediate_scad(target_name, source_file, render_fn, is_png)
    
    # Render based on extension
    try:
        if target.endswith('.stl'):
            render_stl(str(scad_path), target, openscad_path)
        elif target.endswith('.png'):
            render_png(str(scad_path), target, openscad_path)
        else:
            print(f"Unknown target type: {target}", file=sys.stderr)
            return False
        return True
    except subprocess.CalledProcessError as e:
        print(f"Error rendering {target}: {e}", file=sys.stderr)
        return False


def cmd_list(config):
    """List all targets"""
    stl_targets, png_targets = find_targets(config['target_scad_files'])
    all_targets = stl_targets + png_targets
    
    print(f"Target files: {', '.join(config['target_scad_files'])}")
    print(f"Targets: {' '.join(all_targets)}")


def cmd_build(config, specific_targets=None):
    """Build all or specific targets"""
    stl_targets, png_targets = find_targets(config['target_scad_files'])
    all_targets = stl_targets + png_targets
    
    if not all_targets:
        print("No targets found", file=sys.stderr)
        return 1
    
    targets_to_build = specific_targets if specific_targets else all_targets
    
    success = True
    for target in targets_to_build:
        if not build_target(target, config['target_scad_files'], 
                          config['openscad_path'], config['render_fn']):
            success = False
    
    return 0 if success else 1


def cmd_clean(config):
    """Clean intermediate .scad files"""
    stl_targets, png_targets = find_targets(config['target_scad_files'])
    all_targets = stl_targets + png_targets
    
    for target in all_targets:
        target_name = Path(target).stem
        scad_file = Path(f"{target_name}.scad")
        if scad_file.exists():
            print(f"Removing {scad_file}")
            scad_file.unlink()


def main():
    if len(sys.argv) < 2:
        print("Usage: build.py [list|build|clean] [targets...]", file=sys.stderr)
        sys.exit(1)
    
    command = sys.argv[1]
    config = load_config()
    
    if command == "list":
        cmd_list(config)
    elif command == "build":
        targets = sys.argv[2:] if len(sys.argv) > 2 else None
        sys.exit(cmd_build(config, targets))
    elif command == "clean":
        cmd_clean(config)
    else:
        print(f"Unknown command: {command}", file=sys.stderr)
        print("Valid commands: list, build, clean", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()