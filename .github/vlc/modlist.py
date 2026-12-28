import os, sys

root = sys.argv[1] if len(sys.argv) > 1 else 'out/dist'
plugins = os.path.join(root, 'plugins')
mods = set()
for dp, dn, fn in os.walk(plugins):
    for f in fn:
        if f.endswith('.dll') and f.startswith('lib'):
            mods.add(f[3:-len('_plugin.dll')])
out = os.path.join(root, 'modules_built.txt')
open(out, 'w').write('\n'.join(sorted(mods)) + '\n')
print('自编模块数:', len(mods))
