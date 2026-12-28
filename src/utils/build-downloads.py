"""Refresh the public download sets after syncing the standalone Lean mirrors.
Run python src/utils/build-downloads.py from the repository root.
"""
import json
import re
import subprocess
import zipfile
from pathlib import Path

from ast import get_docstring, parse

notes = {
    '__init__': 'Initializes the shared QBD simulation library.',
    'config': 'Physical constants, energy scales and default parameters for graph evolution.',
    'dynamics': 'Computes edge proposal rates and evolves graphs toward equilibrium.',
    'geometry': 'Causal measures, Wasserstein distance and the discrete Einstein tensor.',
    'graph_setup': 'Constructs the initial vacuum graph and injects an energetic event.',
    'observables': 'Counts directed triangles and measures graph density and compliant sites.',
    'qecc': 'Measures local geometric stress on a selected set of graph nodes.',
    'utils': 'Finds three-cycles and checks whether proposed graph changes are permissible.',
    'braids': 'Represents topological braids and fermion states in the shared model.',
    'stabilizers': 'Computes classical stabilizers and their syndromes.',
    'stress_energy': 'Computes the discrete stress-energy tensor from proposal rates.',
    'worldsheets': 'Tools for studying the string and worldsheet limit.',
    'find_vacuum': 'Searches the model parameters for a physically viable vacuum.',
    'run_ensemble': 'Runs an ensemble of simulations for statistical analysis.',
    'test': 'Explores simulation constants and astronomical data in a plotting script.',
}

def describe(src,record):
    if record['folder']=='repo/python':
        return record['title'] or 'Numerical calculation for section '+src.stem
    if record['folder']=='tests':
        return 'Regression checks for model/'+src.name.removeprefix('test_')+'.'
    if src.stem in notes:
        return notes[src.stem]
    doc=get_docstring(parse(src.read_text(encoding='utf-8-sig')))
    return doc.splitlines()[0] if doc else src.stem.replace('_',' ').capitalize()

dest = Path('static/downloads/code')
catalog = json.loads(Path('src/data/ai-downloads-info.json').read_text(encoding='utf-8'))
tracked = set(subprocess.check_output(['git','ls-files','code'],text=True).splitlines())
version = Path('code/lean/lean-toolchain').read_text().strip().split(':v')[1]
headings = {}
for doc in sorted(Path('docs').glob('*/*/[0-9]*.md')):
    headings.update(re.findall(r'^### ([\d.]+) (.+?) \{#',doc.read_text(encoding='utf-8'),re.M))

def bundle(name, entries):
    path = dest / name
    with zipfile.ZipFile(path, 'w') as archive:
        for rel, data in sorted(entries.items()):
            archive.writestr(zipfile.ZipInfo(rel),data,compress_type=zipfile.ZIP_DEFLATED)
    return dict(filename='/downloads/code/'+name,size=path.stat().st_size)

lean = {}
for pkg in catalog['codebase']['lean_bundles']:
    with zipfile.ZipFile(dest / pkg['filename']) as archive:
        for rel in archive.namelist():
            lean[rel] = archive.read(rel)
lean['README.txt'] = (f'Lean {version} — keep lean and lean-mathlib as siblings.\n'
    'With dependencies installed, run lake --offline build in lean, then lean-mathlib.\n')
sets = {'engine':{},'sections':{}}
records = []
for folder in ('model','simulations','tests','repo/python'):
    for src in sorted((Path('code')/folder).glob('*.py')):
        if src.as_posix() not in tracked:
            continue
        rel = src.relative_to('code').as_posix()
        content = src.read_bytes()
        (dest/rel).parent.mkdir(parents=True,exist_ok=True)
        (dest/rel).write_bytes(content)
        sets['sections' if folder=='repo/python' else 'engine'][rel] = content
        record = dict(folder=folder,name=src.name,url='/downloads/code/'+rel,size=len(content),
                      estimated_tokens=round(len(src.read_text(encoding='utf-8'))*.37))
        if folder=='repo/python':
            record['title'] = headings.get(src.stem,'').removeprefix('Calculation: ')
            output = src.parent/'outputs'/(src.stem+'.txt')
            if output.as_posix() in tracked:
                path = output.relative_to('code')
                (dest/path).parent.mkdir(parents=True,exist_ok=True)
                (dest/path).write_bytes(output.read_bytes())
                record['output'] = '/downloads/code/'+path.as_posix()
        record['description'] = describe(src,record)
        records.append(record)

data = dict(version=version,python=records,
    headings={m['section']:headings[m['section']] for m in catalog['codebase']['lean']
              if m['description'].startswith('Lean 4 (') and m['section'] in headings},
    leanBundle=bundle('QBD.zip',lean),
    pythonBundle=bundle('qbd-python.zip',{**sets['engine'],**sets['sections']}),
    pythonBundles={k:bundle('qbd-python-'+k+'.zip',v) for k,v in sets.items()})
Path('src/data/download-sets.json').write_text(json.dumps(data,indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
