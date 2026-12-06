"""Sequential art generation runner (never run image jobs in parallel: codex_image.py picks the newest image)."""
import hashlib, json, os, subprocess, sys, time
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SCRIPT = "D:/Project/Claude/.claude/skills/dual-plan/scripts/codex_image.py"
manifest = json.load(open(sys.argv[1], encoding="utf-8"))
out_dir = os.path.join(ROOT, manifest["out_dir"]); os.makedirs(out_dir, exist_ok=True)
pdir = os.path.join(out_dir, "prompts"); os.makedirs(pdir, exist_ok=True)
only = set(sys.argv[2:])
seen = {}
for f in os.listdir(out_dir):
    if f.endswith(".png"): seen[hashlib.md5(open(os.path.join(out_dir, f), "rb").read()).hexdigest()] = f
log = []
for it in manifest["items"]:
    if only and it["id"] not in only: continue
    out = os.path.join(out_dir, it["id"] + ".png")
    if os.path.exists(out): print("skip", it["id"]); continue
    prompt = manifest["templates"][it["type"]].format(**it, style=manifest["style"], avoid=manifest["avoid"])
    pf = os.path.join(pdir, it["id"] + ".md"); open(pf, "w", encoding="utf-8").write(prompt)
    for attempt in (1, 2):
        cmd = ["python", SCRIPT, "--out", out, "--prompt-file", pf]
        for r in it.get("refs", []): cmd += ["--ref", os.path.join(ROOT, r)]
        t0 = time.time(); p = subprocess.run(cmd, stdin=subprocess.DEVNULL, capture_output=True, text=True)
        ok = os.path.exists(out)
        if ok:
            h = hashlib.md5(open(out, "rb").read()).hexdigest()
            if h in seen: print("DUPLICATE of", seen[h], "for", it["id"]); os.remove(out); ok = False
            else: seen[h] = it["id"] + ".png"
        print(it["id"], "attempt", attempt, "ok" if ok else "FAIL", round(time.time() - t0), "s", flush=True)
        if ok: break
    log.append({"id": it["id"], "ok": ok})
json.dump(log, open(os.path.join(out_dir, "run-log.json"), "w"), indent=1)
print("done", sum(1 for l in log if l["ok"]), "/", len(log))
