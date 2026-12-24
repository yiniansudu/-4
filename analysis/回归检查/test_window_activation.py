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
        self.bar.explore = True
        self.bar.activation = dict(attempts=0, refused=0, modal=0, caption=0)
        self.bar.enabled = Mock(return_value=True)
        self.bar.visible = Mock(return_value=True)
        self.bar.popup = Mock(return_value=50)
        self.bar.owner = Mock(return_value=10)
        self.bar.game.pid = 101
        self.bar.get_pid = lambda hwnd, ptr: setattr(ptr._obj, 'value', 101)
        self.bar.drag = None
        self.bar.minimize_sent = 0
        self.bar.focus = Mock()

    def activate(self, hwnd=30):
        self.bar.on_output_foreground(None, 3, hwnd, 0, 0, 0, 0)

    def test_return_to_air(self):
        self.activate()
        self.bar.focus.assert_called_once_with(10)

    def test_retry_only_while_output_still_foreground(self):
        self.activate()
        self.activate()
        self.activate()
        self.assertEqual(self.bar.focus.call_count, 3)
        self.bar.get_prop.assert_called_with(30, 'Magpie.Windowed')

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

    def test_disabled_owner_targets_own_modal(self):
        self.bar.enabled.side_effect = lambda hwnd: hwnd == 50
        self.activate()
        self.bar.focus.assert_called_once_with(50)
        self.bar.owner.return_value = 40
        self.activate()
        self.bar.focus.assert_called_once_with(50)

    def test_foreign_modal_and_stale_event(self):
        self.bar.enabled.side_effect = lambda hwnd: hwnd == 50
        self.bar.game.pid = 202
        self.activate()
        self.bar.game.pid = 101
        self.bar.foreground.side_effect = [30, 40]
        self.activate()
        self.bar.focus.assert_not_called()

    def test_caption_press_without_eating_mouse_event(self):
        for hit in (8, 9, 20):
            self.assertEqual(self.bar.on_message(20, 0x21, 0, hit), 3)
        self.bar.focus.assert_not_called()
        self.assertEqual(self.bar.on_message(20, 0x21, 0, 2), 3)
        self.bar.focus.assert_called_once_with(10)

    def test_foreground_refusal_recorded(self):
        self.bar.focus.return_value = False
        self.activate()
        self.assertEqual(self.bar.activation['refused'], 1)
        self.bar.foreground.return_value = 40
        self.activate()
        self.bar.focus.assert_called_once_with(10)
