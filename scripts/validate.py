"""Proportional validation. Visual capture is an explicit, separate command."""
import argparse
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

def run(*args):
    subprocess.run(args, cwd=ROOT, check=True)

def ps(script, *args):
    run('powershell', '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', str(ROOT / 'scripts' / script), *args)

def static():
    for path in sorted((ROOT / 'source').glob('*.pas')):
        if not path.read_bytes().startswith(b'\xef\xbb\xbf'):
            raise ValueError(f'Missing explicit UTF-8 BOM: {path}')
        text = path.read_text(encoding='utf-8-sig', errors='strict')
        if not re.search(r'unit\s+RhemaVCL\.\w+;', text):
            raise ValueError(f'Unexpected namespace: {path}')
        if re.search(r'\b(?:FireDAC|Horse|RhemAliceFood)\.', text, re.I):
            raise ValueError(f'Business dependency: {path}')
        if '{$R *.dfm}' in text and not path.with_suffix('.dfm').is_file():
            raise ValueError(f'Missing DFM: {path}')
    for name in ('RhemaVCLR', 'RhemaVCLD'):
        text = (ROOT / 'packages' / (name + '.dpk')).read_text(encoding='utf-8-sig')
        for unit in re.findall(r"in\s+'([^']+)'", text):
            if not (ROOT / 'packages' / unit.replace('\\', '/')).is_file():
                raise ValueError(f'Missing package unit: {unit}')
    for script in (ROOT / 'scripts').glob('*.ps1'):
        # Parse without executing installer or touching registry.
        escaped = str(script).replace("'", "''")
        run('powershell', '-NoProfile', '-Command',
            f"$e=$null; [void][System.Management.Automation.Language.Parser]::ParseFile('{escaped}',[ref]$null,[ref]$e); if($e.Count){{$e; exit 1}}")
    lock = json.loads((ROOT / 'dependencies/virtualtreeview.lock.json').read_text(encoding='utf-8-sig'))
    if len(lock['commit']) != 40:
        raise ValueError('Dependency lock must pin a full commit')
    icon = ROOT / 'source/RhemaVCL.Icons.res'
    print('Static checks PASS; icon resource SHA256:', hashlib.sha256(icon.read_bytes()).hexdigest(), flush=True)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('profile', choices=['fast', 'regression', 'full'], nargs='?', default='fast')
    args = parser.parse_args()
    static()
    if args.profile == 'fast':
        if (ROOT / 'build/environment.json').is_file():
            ps('build.ps1', '-Target', 'Tests', '-Run', '-Category', 'Theme')
        else:
            print('Relevant Delphi tests SKIPPED: run install.ps1 on the Delphi host first.', flush=True)
    if args.profile == 'full':
        ps('install.ps1')
        ps('build.ps1', '-Target', 'Gallery')
        ps('build.ps1', '-Target', 'Demo')
    if args.profile in ('regression', 'full'):
        ps('build.ps1', '-Target', 'Tests', '-Run')
    print(f'{args.profile}: PASS (IDE acceptance and visual capture are separate)', flush=True)

if __name__ == '__main__':
    try:
        main()
    except (ValueError, OSError, subprocess.CalledProcessError) as error:
        print(error, file=sys.stderr)
        sys.exit(1)
