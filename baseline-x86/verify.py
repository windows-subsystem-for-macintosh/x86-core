from pathlib import Path
import tempfile,shutil,subprocess,hashlib,os,tarfile
base=Path(__file__).resolve().parent
root=base.parent
orig=base/'baseline-network/MODIFIED_FILE.tar.gz'
with tarfile.open(orig) as tar:
 files=[Path(x) for x in tar.getnames()]
extra=[Path('WSM-Local.cmd'),*sorted(p.relative_to(root) for p in (base/'local').iterdir() if p.is_file())]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def tree(folder):return {str(p.relative_to(folder)):sha(p) for p in folder.rglob('*') if p.is_file()}
log=(base/'VERIFICATION.txt').open('w')
def run(cmd,cwd):
 r=subprocess.run(cmd,cwd=cwd,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
 print('cwd:',cwd,'command:',cmd,'exit:',r.returncode,'stdout:',r.stdout.decode(),'stderr:',r.stderr.decode(),file=log)
 r.check_returncode()
 return r.stdout
with tempfile.TemporaryDirectory() as d:
 d=Path(d)
 a,b,c=d/'a',d/'b',d/'c'
 with tarfile.open(orig) as tar:tar.extractall(a,filter='data')
 for f in files:(a/f).chmod(0o644)
 for f in files+extra:
    (b/f).parent.mkdir(parents=True,exist_ok=True)
    shutil.copyfile(root/f,b/f)
 print("BASELINE hashes:",tree(a),file=log)
 cmd=['python3',str(base/'route.py')]
 before=run(cmd,a)
 print("MODIFIED hashes:",tree(b),file=log)
 after=run(cmd,b)
 assert b"local=absent" in before and b"local=WSM-Local" in after and b"en0=managed" in before and b"en0=managed" in after
 with tarfile.open(base/'MODIFIED_FILE.tar.gz','w:gz') as tar:
    for f in files+extra:tar.add(b/f,arcname=str(f))
 r=subprocess.run(['git','diff','--no-index','--binary','--no-prefix','a','b'],cwd=d,capture_output=True)
 assert r.returncode==1,r.stderr
 (base/'DIFF_FILE.patch').write_bytes(r.stdout)
 shutil.copytree(a,c)
 run(['git','-c','core.whitespace=cr-at-eol','apply',str(base/'DIFF_FILE.patch')],c)
 assert tree(c)==tree(b)
 rollback=base/'ROLLBACK.sh'
 rollback.write_text("""#!/bin/sh
set -eu
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
target=${1:?provide a modified project copy}
test -d "$target"
cd "$target"
""" + ''.join(f'echo "{sha(b/f)}  {f}" | sha256sum -c -\n' for f in files+extra)
 + f'echo "{sha(orig)}  $here/baseline-network/MODIFIED_FILE.tar.gz" | sha256sum -c -\ntar -xzf "$here/baseline-network/MODIFIED_FILE.tar.gz"\n' 
 + ''.join(f'rm -- "{f}"\n' for f in extra))
 rollback.chmod(0o755)
 print("ROLLBACK",file=log)
 run([str(rollback),str(c)],d)
 assert run(cmd,c)==before and tree(c)==tree(a)
 print("RESTORED hashes:",tree(c),file=log)
 run(['git','-c','core.whitespace=cr-at-eol','apply',str(base/'DIFF_FILE.patch')],c)
 assert tree(c)==tree(b)
 with tarfile.open(base/'MODIFIED_FILE.tar.gz') as tar:
    for f in files+extra:assert hashlib.sha256(tar.extractfile(str(f)).read()).hexdigest()==sha(root/f)
 run(['python3','-B','wsl-native/test_baseline.py','-v'],b)
 for item in (b/'wsl-native/local').glob('*.sh'):run(['bash','-n',str(item)],b)
 run(['sh','-n','wsl-native/local/wsm'],b)
 run(['gcc','-Wall','-Wextra','-Werror','-fsyntax-only','wsl-native/local/abi.c'],b)
 for script in (b/'wsl-native/local').glob('*.py'):compile(script.read_bytes(),str(script),'exec')
 print("verified: independent WSM-Local, previous WSM route unchanged, rollback and reapply",file=log)
 for n in ['MODIFIED_FILE.tar.gz','DIFF_FILE.patch','ROLLBACK.sh']:print(n,sha(base/n),file=log)
log.close()
for n in ['MODIFIED_FILE.tar.gz','DIFF_FILE.patch','VERIFICATION.txt','ROLLBACK.sh']:print(base/n,sha(base/n))

