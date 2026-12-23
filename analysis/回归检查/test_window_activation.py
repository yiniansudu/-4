import sys
import unittest
from pathlib import Path
from unittest.mock import Mock

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'explorer-display'))
from window_bar import WindowBar


class WindowActivation(unittest.TestCase):
    def setUp(self):
        self.bar = WindowBar.__new__(WindowBar)
        self.bar.source, self.bar.caption = 10, 20
        self.bar.scaled_window = Mock(return_value=30)
        self.bar.foreground = Mock(return_value=30)
        self.bar.get_prop = Mock(return_value=1)
        self.bar.iconic = Mock(return_value=False)
        self.bar.game = Mock()
        self.bar.game.poll.return_value = None
        self.bar.drag = None
        self.bar.minimize_sent = 0
        self.bar.focus = Mock()

    def activate(self, hwnd=30):
        self.bar.on_output_foreground(None, 3, hwnd, 0, 0, 0, 0)

    def test_return_to_air(self):
        self.activate()
        self.bar.focus.assert_called_once_with(10)

    def test_foreign_stale_or_caption(self):
        self.activate(40)
        self.activate(20)
        self.bar.foreground.return_value = 40
        self.activate()
        self.bar.focus.assert_not_called()

    def test_fullscreen_minimized_drag_and_exit(self):
        self.bar.get_prop.return_value = 0
        self.activate()
        self.bar.get_prop.return_value = 1
        self.bar.iconic.return_value = True
        self.activate()
        self.bar.iconic.return_value = False
        self.bar.drag = (5, 6)
        self.activate()
        self.bar.drag = None
        self.bar.game.poll.return_value = 0
        self.activate()
        self.bar.focus.assert_not_called()
