import os
import sys
import unittest

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if ROOT not in sys.path:
    sys.path.insert(0, ROOT)

from ghjudge import sample  # noqa: E402


class PathGuardianSampleTests(sample.SampleChecks):
    root_file = __file__
    workflows = (".github/workflows/frontend.yml", ".github/workflows/backend.yml", ".github/workflows/release.yml")


if __name__ == "__main__":
    unittest.main()
