import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import check_queue_job_registration as checker  # noqa: E402


class QueueJobRegistrationTests(unittest.TestCase):
    def test_dispatched_but_unregistered_job_is_reported(self):
        sources = {
            "Scheduler.swift": "try await queue.dispatch(\n  PollJob.self,\n  .init()\n)",
            "configureQueues.swift": "app.queues.add(OtherJob())",
        }
        self.assertEqual(list(checker.find_unregistered(sources)), ["PollJob"])

    def test_registered_job_passes(self):
        sources = {
            "Scheduler.swift": "try await queue.dispatch(PollJob.self, .init())",
            "configureQueues.swift": "app.queues.add(\n  PollJob(\n    dep: x\n  )\n)",
        }
        self.assertEqual(checker.find_unregistered(sources), {})

    def test_commented_out_registration_does_not_count(self):
        sources = {
            "Scheduler.swift": "queue.dispatch(PollJob.self, .init())",
            "configureQueues.swift": "// app.queues.add(PollJob())",
        }
        self.assertEqual(list(checker.find_unregistered(sources)), ["PollJob"])

    def test_empty_source_tree_fails(self):
        self.assertEqual(checker.main(["x", "/nonexistent/queue-job-check"]), 1)

    def test_repository_registers_every_dispatched_job(self):
        root = Path(__file__).resolve().parents[2] / "AetherAG" / "Sources" / "AetherAGMailServer"
        if not root.is_dir():
            self.skipTest("AetherAG submodule not checked out")
        self.assertEqual(checker.find_unregistered(checker.load_sources(root)), {})


if __name__ == "__main__":
    unittest.main()
