#!/usr/bin/env python3
"""Print the README loss-attribution block from the probe's own --attribute output."""
import pathlib
import subprocess
import sys

HERE = pathlib.Path(__file__).parent


def main():
    p = subprocess.run([sys.executable, str(HERE / "probe.py"), "--attribute"],
                       capture_output=True, text=True, cwd=HERE)
    if p.returncode != 0:
        sys.stderr.write(p.stderr)
        return p.returncode
    print("`python3 probe.py --attribute` prints:")
    print()
    print("```")
    print(p.stdout.rstrip("\n"))
    print("```")
    return 0


if __name__ == "__main__":
    sys.exit(main())
