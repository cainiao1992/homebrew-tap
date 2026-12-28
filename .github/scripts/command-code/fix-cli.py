import re, sys

path = "dist/cli.mjs"
s = open(path, encoding="utf-8").read()
patched = False

# 1) variant loader: route through the shim-provided variant with pinned wasm
old = 'return e(import("@jitl/quickjs-wasmfile-release-sync"))'
new = 'return e(Promise.resolve(globalThis.__cmdVariant))'
if old in s:
    s = s.replace(old, new)
    patched = True
elif new in s:
    patched = True
else:
    sys.exit("variant loader pattern not found")

# 2) version lookup walks the real filesystem for package.json; under $bunfs
#    the walk terminates without finding one. Fall back to a built-in manifest.
if "__cmdPkg" not in s:
    pristine = re.compile(
        r'function getPackageJson\(e\)\{let n=r\(h\(e\)\);const\{root:i\}=s\(n\);for\(\;\;\)\{.*?n=r\(n\)\}\}'
    )
    once_patched = re.compile(
        r'function getPackageJson\(e\)\{try\{.*?\}catch\{\}return\{name:"command-code"[^}]*\}\}'
    )
    m = pristine.search(s) or once_patched.search(s)
    if not m:
        sys.exit("getPackageJson pattern not found")
    body = m.group(0)
    if "try{" in body:
        # already wrapped by an earlier run of this script; swap the inline
        # manifest for the shared __cmdPkg symbol
        fixed = body[: body.rfind("catch{}return{")] + "catch{}return __cmdPkg}"
    else:
        # wrap the filesystem walk in try/catch: rewrite
        #   function f(e){let...;for(;;){...}if(...)throw...;n=r(n)}}  (fn end)
        # to
        #   function f(e){try{let...;...;n=r(n)}}catch{}return __cmdPkg}
        head = body[: body.index("{") + 1]
        rest = body[body.index("{") + 1 :]
        fixed = f"{head}try{{{rest}catch{{}}return __cmdPkg}}"
    s = s.replace(body, fixed)
    patched = True

if patched:
    open(path, "w", encoding="utf-8").write(s)
    print("cli.mjs patched: variant + version fallback (idempotent)")
