#!/usr/bin/env python3
"""
validate-pocs.py — sanity-check concept-storm POC set(s).

Usage:
  python3 validate-pocs.py <dir>     # a run subfolder, e.g. _POCs/skillbound
  python3 validate-pocs.py _POCs      # no poc.*.html directly here -> validate every run subfolder
  python3 validate-pocs.py            # defaults to _POCs

Checks each poc.*.html is genuinely standalone and well-formed:
  - no external network references (http/https/protocol-relative), allowing only
    w3.org SVG/XML namespaces and data: URIs
  - no CDN/framework giveaways (@import, googleapis, unpkg, jsdelivr, cdnjs)
  - balanced <script>/<style>/<body>/<html> tags
  - carries the footer badge "local demo, no server"
  - has a <script> (real interactions, not a static mockup)
If a run has index.html with a POCS[] array, cross-checks slugs <-> files.

Exit code 0 if clean, 1 if any problems. No third-party dependencies.
"""
import re, os, sys, glob

def check_dir(d):
    """Validate one run folder. Returns list of (slug, [flags])."""
    files = sorted(glob.glob(os.path.join(d, "poc.*.html")))
    problems = []
    print(f"{'concept':28} {'lines':>6} {'KB':>5}  status")
    print("-" * 60)
    for f in files:
        slug = os.path.basename(f)[4:-5]
        txt = open(f, encoding="utf-8", errors="replace").read()
        flags = []

        ext = []
        for m in re.findall(r'(?:src|href)\s*=\s*["\']([^"\']+)["\']', txt):
            if m.startswith(("http://www.w3.org", "#", "data:", "mailto:", "javascript:", "tel:")):
                continue
            if m.startswith(("http://", "https://", "//")):
                ext.append(m)
        for bad in ("@import", "googleapis", "unpkg", "jsdelivr", "cdnjs", "fonts.g"):
            if bad in txt:
                ext.append(bad)
        if ext:
            flags.append("EXTERNAL:" + ",".join(ext[:3]))

        bal = []
        for t in ("script", "style", "body", "html"):
            o = len(re.findall(r"<%s[ >]" % t, txt))
            c = len(re.findall(r"</%s>" % t, txt))
            if o != c:
                bal.append(f"{t} {o}/{c}")
        if bal:
            flags.append("UNBALANCED:" + "; ".join(bal))

        if "local demo, no server" not in txt:
            flags.append("NO-BADGE")
        if "<script" not in txt:
            flags.append("NO-SCRIPT(static?)")

        status = "OK" if not flags else "  ".join(flags)
        print(f"{slug:28} {txt.count(chr(10))+1:6} {len(txt)//1024:5}  {status}")
        if flags:
            problems.append((slug, flags))

    gal = os.path.join(d, "index.html")
    if os.path.exists(gal):
        g = open(gal, encoding="utf-8", errors="replace").read()
        listed = sorted(set(re.findall(r"slug\s*:\s*['\"]([a-z0-9-]+)['\"]", g)))
        on_disk = sorted(os.path.basename(f)[4:-5] for f in files)
        if listed:
            print(f"\ngallery lists {len(listed)} / on disk {len(on_disk)}")
            miss = [s for s in listed if s not in on_disk]
            extra = [s for s in on_disk if s not in listed]
            if miss:  print("  in gallery but no file:", miss); problems.append(("gallery", ["dead links"]))
            if extra: print("  file but not in gallery:", extra); problems.append(("gallery", ["unlisted"]))
    return problems, len(files)

def main():
    root = sys.argv[1] if len(sys.argv) > 1 else "_POCs"
    if not os.path.isdir(root):
        print(f"not a directory: {root}"); return 1

    # A single run folder, or a parent holding many runs?
    if glob.glob(os.path.join(root, "poc.*.html")):
        runs = [root]
    else:
        runs = sorted(p for p in glob.glob(os.path.join(root, "*"))
                      if os.path.isdir(p) and glob.glob(os.path.join(p, "poc.*.html")))
    if not runs:
        print(f"no poc.*.html found in {root} or its subfolders"); return 1

    all_problems, total = [], 0
    for d in runs:
        if len(runs) > 1:
            print(f"\n=== {os.path.relpath(d)} ===")
        probs, n = check_dir(d)
        total += n
        all_problems += [(os.path.relpath(d), s, fl) for (s, fl) in probs]

    print()
    if all_problems:
        print(f"PROBLEMS in {len(all_problems)} file(s):")
        for run, slug, flags in all_problems:
            print(f"  {run}/{slug}: {'; '.join(flags)}")
        return 1
    print(f"All {total} POCs across {len(runs)} run(s) clean: standalone, balanced, badged, interactive.")
    return 0

if __name__ == "__main__":
    sys.exit(main())
