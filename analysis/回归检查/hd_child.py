"""Run each isolated HD launch in its own Python process, as the daily CMD does."""
import json
from pathlib import Path
import sys

sandbox, profile, variant = sys.argv[1:]
root = Path(sandbox)
sys.path.insert(0,str(root/"explorer-display"))
import launch

launch.MAGPIE = root/"magpie"
steps = json.loads((root/"造梦西游4"/"test-data"/(profile+"-steps.json")).read_text(encoding="utf-8"))
launch.run("hd",root,"test-data/Regression.xml",profile,steps,variant)
