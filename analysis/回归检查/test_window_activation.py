import ctypes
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
        self.bar.key = Mock(return_value=0)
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

    def test_foreign_foreground_keeps_caption_stable_without_z_order_move(self):
        self.bar.shown = True
        self.bar.placement = (0, 0, 600, 100)
        self.bar.show = Mock()
        self.bar.move = Mock()
        self.bar.direct_input = Mock()

        self.bar.handle_foreign_foreground(40, 30, 12.0)

        self.bar.direct_input.assert_called_once_with(40, 30, 12.0)
        self.bar.show.assert_not_called()
        self.bar.move.assert_not_called()
        self.assertTrue(self.bar.shown)

    def test_foreign_foreground_does_not_toggle_caption_visibility(self):
        self.bar.shown = True
        self.bar.show = Mock()
        self.bar.direct_input = Mock()

        for _ in range(20):
            self.bar.handle_foreign_foreground(40, 30, 12.0)

        self.bar.show.assert_not_called()
        self.assertTrue(self.bar.shown)

    def test_caption_is_removed_from_topmost_band_when_placed(self):
        self.bar.shown = False
        self.bar.placement = None
        self.bar.move = Mock()

        self.bar.place((10, 20, 600, 100))

        self.bar.move.assert_called_once()
        self.assertEqual(self.bar.move.call_args.args[1].value, ctypes.c_void_p(-2).value)
        self.assertEqual(self.bar.move.call_args.args[2:], (10, 20, 600, 100, 0x0250))
        self.assertTrue(self.bar.shown)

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

    def obstruction(self):
        from ctypes.wintypes import RECT
        b = self.bar
        b.foreground.return_value = 40
        b.suspended = b.foreign_since = None
        b.capture_window = Mock(return_value=30)
        b.post = Mock(return_value=True)
        props = {"Magpie.Windowed": 1, "Magpie.SrcHWND": 10}
        for key, values in (("Src", (130, 80, 1070, 670)), ("Dest", (4, 1, 1196, 749))):
            for side, value in zip(("Left","Top","Right","Bottom"),values):
                props["Magpie." + key + side] = value
        b.get_prop.side_effect = lambda hwnd, key: props.get(key)
        b.bounds = Mock(return_value=RECT(20, 50, 400, 610))
        # Visible at (10,200), but AIR's mapped point (135,237) is behind the other window.
        def pointer(ptr):
            ptr._obj.x, ptr._obj.y = 10,200
            return True
        b.pointer = pointer
        return props

    def test_partial_occlusion_switches_once_and_never_activates(self):
        self.obstruction()
        b = self.bar
        b.direct_input(40,30,1)
        b.direct_input(40,30,1.15)
        b.post.assert_not_called()
        b.direct_input(40,30,1.2)
        b.direct_input(40,30,2)
        b.post.assert_called_once_with(30,0x10,0,0)
        self.assertTrue(b.restore_pending)
        b.focus.assert_not_called()

    def test_keep_hd_when_pointer_is_not_in_a_blocked_mapping(self):
        self.obstruction()
        b = self.bar
        for x,y in ((100,200),(600,200),(1200,100),(12,730)):
            def pointer(ptr):
                ptr._obj.x, ptr._obj.y = x,y
                return True
            b.pointer = pointer
            b.direct_input(40,30,1)
            b.direct_input(40,30,3)
            b.post.assert_not_called()
            b.focus.assert_not_called()
        b.pointer = Mock(return_value=False)
        b.direct_input(40,30,4)
        b.direct_input(40,30,5)
        b.post.assert_not_called()

    def test_negative_screen_origin_and_pixel_rounding(self):
        from ctypes.wintypes import RECT
        b = self.bar
        def pointer(ptr):
            ptr._obj.x, ptr._obj.y = -999, 100
            return True
        b.pointer = pointer
        # Destination offset 1 maps to source offset 1, not 0.
        src = RECT(-870, 40, 70, 630)
        dest = RECT(-1000, 0, 192, 748)
        self.assertTrue(b.input_conflict((RECT(-869,0,-800,600),src,dest)))
        self.assertFalse(b.input_conflict((RECT(-920,0,-869,600),src,dest)))
        self.assertFalse(b.input_conflict((src,src,RECT(-999,0,-998,748))))

    def test_keep_hd_does_not_lose_first_click_fallback(self):
        self.obstruction()
        b = self.bar
        risk = b.pointer
        b.pointer = Mock(return_value=False)
        b.direct_input(40,30,1)
        b.direct_input(40,30,2)
        b.post.assert_not_called()
        b.pointer = risk
        b.direct_input(40,30,2.05)
        b.post.assert_called_once_with(30,0x10,0,0)

    def test_unobstructed_and_fully_hidden(self):
        from ctypes.wintypes import RECT
        self.obstruction()
        b = self.bar
        for rect in (RECT(-3,-2,1200,800), RECT(0,0,125,700), RECT(1110,0,1660,700)):
            b.bounds.return_value = rect
            self.assertFalse(b.blocked(40,30))

    def test_no_suspend_on_modal_drag_or_capture_replacement(self):
        props = self.obstruction()
        b = self.bar
        for attr, state in (("enabled",False),("iconic",True),("capture_window",31),("foreground",41)):
            callback = getattr(b,attr)
            previous = callback.return_value
            callback.return_value = state
            b.direct_input(40,30,1)
            b.direct_input(40,30,2)
            callback.return_value = previous
        b.drag = (1,2)
        b.direct_input(40,30,3)
        b.direct_input(40,30,4)
        b.drag = None
        props["Magpie.SrcHWND"] = 99
        b.direct_input(40,30,5)
        b.direct_input(40,30,6)
        b.post.assert_not_called()

    def test_foreign_drag_never_resizes_under_pointer(self):
        self.obstruction()
        b = self.bar
        b.direct_input(40, 30, 1)
        b.key.return_value = 0x8000
        b.direct_input(40, 30, 1.5)
        b.key.return_value = 0
        b.direct_input(40, 30, 2)
        b.post.assert_not_called()
        b.direct_input(40, 30, 2.2)
        b.post.assert_called_once_with(30, 0x0010, 0, 0)
        b.focus.assert_not_called()

    def test_restore_only_when_released_and_no_output(self):
        from unittest.mock import patch
        self.obstruction()
        b = self.bar
        b.was_minimized = False
        b.restore_pending = True
        b.foreground.return_value = b.source
        b.capture_window.return_value = b.scaled_window.return_value = None
        b.shown = False
        b.magpie = Mock()
        b.key = Mock(return_value=0x8000)
        b.send_timeout = Mock(return_value=1)
        b.send_hotkey = Mock()
        with patch("window_bar.time.monotonic", side_effect=[1,2,3,3.2,4]):
            b.follow()
            b.follow()
            b.key.return_value = 0
            b.follow()
            b.follow()
            b.send_hotkey.assert_not_called()
            b.follow()
        b.send_hotkey.assert_called_once_with(1)
        b.focus.assert_not_called()

    def test_restore_requires_output_and_has_bounded_retries(self):
        from unittest.mock import patch
        self.obstruction()
        b = self.bar
        b.was_minimized = b.shown = False
        b.ready_since = None
        b.restore_pending = True
        b.foreground.return_value = b.source
        b.capture_window.return_value = b.scaled_window.return_value = None
        b.magpie = Mock()
        b.send_timeout = Mock(return_value=1)
        b.send_hotkey = Mock(return_value=True)
        with patch('window_bar.time.monotonic') as clock:
            def follow(t):
                clock.return_value = t
                b.follow()
            follow(1)
            follow(1.7)
            self.assertTrue(b.restore_pending)
            follow(3)
            b.capture_window.return_value = 30  # created, still invisible
            follow(6)
            follow(7)
            b.send_hotkey.assert_called_once_with(1)
            b.capture_window.return_value = None
            follow(8)
            follow(8.7)
            self.assertEqual(b.send_hotkey.call_count,2)
            follow(13)
            follow(15)
            self.assertFalse(b.restore_pending)
            self.assertEqual(b.activation['restoreTimeouts'],1)
            self.assertEqual(b.send_hotkey.call_count,2)
            b.restore_pending = True
            follow(16)
            follow(17)
            b.capture_window.return_value = b.scaled_window.return_value = 30
            b.get_rect = Mock(return_value=False)
            follow(17.1)
            follow(25)
            self.assertFalse(b.restore_pending)
            self.assertEqual(b.restore_attempts,0)
            self.assertEqual(b.send_hotkey.call_count,3)
            b.focus.assert_not_called()

    def test_hd_disappearance_and_flashing_output(self):
        from unittest.mock import patch
        self.obstruction()
        b = self.bar
        b.was_minimized = b.shown = b.restore_pending = False
        b.foreground.return_value = b.source
        b.magpie = Mock()
        b.get_rect = Mock(return_value=False)
        b.send_timeout = Mock(return_value=1)
        b.send_hotkey = Mock(return_value=True)
        with patch('window_bar.time.monotonic') as clock:
            def tick(t,visible=True,hidden=False):
                clock.return_value = t
                b.capture_window.return_value = 30 if visible or hidden else None
                b.scaled_window.return_value = 30 if visible else None
                b.follow()
            tick(1)
            tick(5)
            tick(6,False,True)
            tick(8,False,True)
            tick(9)
            b.send_hotkey.assert_not_called()
            tick(10,False)
            tick(11,False)
            b.send_hotkey.assert_called_once_with(1)
            tick(11.2)
            tick(11.3,False)
            tick(15,False)
            tick(16,False)
            self.assertEqual(b.send_hotkey.call_count,2)
            tick(16.1)
            tick(16.2,False)
            for t in (20,21,23,30):
                tick(t,False)
            self.assertEqual(b.send_hotkey.call_count,2)
            self.assertFalse(b.restore_pending)
            b.focus.assert_not_called()

    def test_fullscreen_output_transition_is_not_mistaken_for_windowed_loss(self):
        b = self.bar
        b.had_windowed = True
        b.suspended = b.restore_pending = False
        b.last_output_mode = None
        b.foreground.return_value = b.source
        b.magpie = Mock()
        b.scaled_window = Mock(return_value=30)
        b.capture_window = Mock(return_value=30)
        b.get_prop.side_effect = lambda hwnd, key: 0 if key == "Magpie.Windowed" else b.source
        b.monitor_output(30, 10)
        self.assertEqual(b.last_output_mode, "fullscreen")
        self.assertFalse(b.restore_pending)
        b.capture_window.return_value = None
        b.monitor_output(None, 11)
        self.assertFalse(b.restore_pending)
        b.scaled_window.return_value = 30
        b.capture_window.return_value = 30
        b.get_prop.side_effect = lambda hwnd, key: 1 if key == "Magpie.Windowed" else b.source
        b.monitor_output(30, 12)
        self.assertEqual(b.last_output_mode, "windowed")
        self.assertFalse(b.restore_pending)

    def test_genuine_output_loss_after_fullscreen_grace_is_recovered(self):
        from unittest.mock import patch
        b = self.bar
        b.had_windowed = False
        b.suspended = b.restore_pending = False
        b.last_output_mode = "fullscreen"
        b.fullscreen_transition_since = 10
        b.scaled_window = Mock(return_value=None)
        b.capture_window = Mock(return_value=None)
        with patch("window_bar.time.monotonic"):
            b.monitor_output(None, 14.9)
            self.assertFalse(b.restore_pending)
            b.monitor_output(None, 15.1)
        self.assertTrue(b.restore_pending)
        self.assertEqual(b.activation["outputLosses"], 1)

    def test_persistently_hidden_fullscreen_output_is_not_ignored_forever(self):
        from unittest.mock import patch
        b = self.bar
        b.had_windowed = False
        b.suspended = b.restore_pending = False
        b.last_output_mode = None
        b.fullscreen_transition_since = None
        b.scaled_window = Mock(return_value=30)
        b.capture_window = Mock(return_value=30)
        b.get_prop.side_effect = lambda hwnd, key: 0 if key == "Magpie.Windowed" else b.source
        b.monitor_output(30, 10)
        b.scaled_window.return_value = None
        with patch("window_bar.time.monotonic"):
            b.monitor_output(None, 14.9)
            self.assertFalse(b.restore_pending)
            b.monitor_output(None, 15.1)
        self.assertTrue(b.restore_pending)
        self.assertEqual(b.activation["outputLosses"], 1)

    def test_failed_direct_resume_preserves_user_resize(self):
        from types import SimpleNamespace
        from direct_surface import DirectSurface
        surface = DirectSurface.__new__(DirectSurface)
        original = (100, 100, 1192, 748)
        resized = (100, 100, 1050, 720)
        surface.bar = SimpleNamespace(capture_window=Mock(return_value=None), activation={})
        surface.fitted = original
        surface.deadline = 5
        surface.client = Mock(return_value=resized)
        surface.fit = Mock()
        surface.clear_preview = Mock(side_effect=lambda: setattr(surface, "deadline", 0))
        surface.update(None, 5)
        surface.fit.assert_not_called()
        self.assertFalse(surface.deadline)

    def test_failed_direct_resume_refits_unchanged_native_client(self):
        from types import SimpleNamespace
        from direct_surface import DirectSurface
        surface = DirectSurface.__new__(DirectSurface)
        original = (100, 100, 1192, 748)
        surface.bar = SimpleNamespace(capture_window=Mock(return_value=None), activation={})
        surface.fitted = original
        surface.deadline = 5
        surface.client = Mock(return_value=original)
        surface.fit = Mock()
        surface.clear_preview = Mock(side_effect=lambda: setattr(surface, "deadline", 0))
        surface.update(None, 5)
        surface.fit.assert_called_once_with()

    def test_full_controls_only_own_game(self):
        b = self.bar
        b.full = b.shown = True
        b.post, b.show, b.send_hotkey = Mock(), Mock(), Mock()
        b.foreground.return_value = b.source
        b.on_message(20,0x00A5,0,0)
        self.assertTrue(b.collapsed and b.await_leave and not b.shown)
        b.toggle_strip()
        self.assertFalse(b.collapsed)
        b.on_message(20,0x112,0xF030,0)
        b.send_hotkey.assert_called_once_with(1)
        b.on_message(20,0x112,0xF020,0)
        b.post.assert_called_once_with(10,0x112,0xF020,0)
        b.post.reset_mock()
        b.on_message(20,0x112,0xF060,0)
        b.post.assert_called_once_with(10,0x112,0xF060,0)

    def test_session_command_pid_and_foreground(self):
        from window_bar import session_command
        from types import SimpleNamespace
        magpie = SimpleNamespace(pid=202, poll=lambda:None)
        api = {"FindWindowExW": Mock(side_effect=[91,92,92,92]),
               "GetWindowThreadProcessId": lambda hwnd, out: setattr(out._obj, "value", {10:101,91:200,92:202}[hwnd]),
               "GetForegroundWindow": Mock(return_value=10),
               "IsWindowEnabled": Mock(return_value=True), "IsIconic": Mock(return_value=False),
               "SendMessageTimeoutW": Mock(return_value=1)}
        def command():
            return session_command(lambda name,*args:api[name], self.bar.game,10,magpie,1)
        self.assertTrue(command())
        send = api["SendMessageTimeoutW"]
        self.assertEqual(send.call_args.args[:3],(92,0x312,1))
        api["GetForegroundWindow"].return_value=40
        self.assertFalse(command())
        api["GetForegroundWindow"].return_value=10
        self.bar.game.pid=999
        self.assertFalse(command())
        self.assertEqual(send.call_count,1)

    def test_configuration_separates_stable_and_exploration(self):
        import launch
        from unittest.mock import patch
        template = launch.PROJECT / "explorer-display/magpie-hd.default.json"
        read_template = launch.read_json
        with patch.object(launch, "read_json", side_effect=lambda _: read_template(template)), \
             patch.object(launch, "write_json") as write:
            launch.configure_magpie(Path("example"),False)
            stable = write.call_args.args[1]["profiles"][1]
            launch.configure_magpie(Path("example"),True)
            explore = write.call_args.args[1]["profiles"][1]
        self.assertEqual((stable["autoScale"],stable["fullscreenInitialToolbarState"]),(2,2))
        self.assertEqual((explore["autoScale"],explore["fullscreenInitialToolbarState"]),(0,0))
        for field in ("scalingMode","captureMethod","cropping","customInitialWindowedScaleFactor"):
            self.assertEqual(stable[field],explore[field])



    def test_runtime_background_keeps_caption_and_capture_untouched(self):
        b = self.bar
        b.foreground.return_value = 40
        b.scaled_window.return_value = 30
        b.get_pid = lambda hwnd, ptr: setattr(ptr._obj, "value", 999)
        b.magpie = Mock(pid=202)
        b.monitor_output = Mock()
        b.poll_shortcuts = Mock()
        b.capture_window = Mock(return_value=30)
        b.handle_foreign_foreground = Mock()
        b.hide = Mock()
        b.show = Mock()
        b.move = Mock()
        b.minimize_sent = 0
        b.was_minimized = False
        b.restore_pending = False
        b.suspended = None
        b.last_active = 0
        b.follow()
        b.handle_foreign_foreground.assert_not_called()
        b.hide.assert_not_called()
        b.show.assert_not_called()
        b.move.assert_not_called()
        b.capture_window.assert_not_called()

    def test_caption_moves_only_after_output_geometry_changes(self):
        from ctypes.wintypes import RECT
        b = self.bar
        b.foreground.return_value = b.source
        b.scaled_window.return_value = 30
        b.get_pid = lambda hwnd, ptr: setattr(ptr._obj, "value", 101)
        b.magpie = Mock(pid=202)
        b.monitor_output = Mock()
        b.poll_shortcuts = Mock()
        b.capture_window = Mock(return_value=30)
        b.dpi = Mock(return_value=96)
        b.minimize_sent = 0
        b.was_minimized = False
        b.restore_pending = False
        b.suspended = None
        b.last_active = 0
        b.rect = RECT(100, 100, 1292, 849)
        b.get_rect = lambda hwnd, out: (setattr(out._obj, "left", b.rect.left),
                                        setattr(out._obj, "top", b.rect.top),
                                        setattr(out._obj, "right", b.rect.right),
                                        setattr(out._obj, "bottom", b.rect.bottom), True)[-1]
        b.display_strip = Mock()
        b.follow()
        b.follow()
        b.display_strip.assert_called_once()
        b.rect = RECT(100, 100, 1400, 920)
        b.follow()
        self.assertEqual(b.display_strip.call_count, 2)

    def test_integrated_title_is_exploration_only(self):
        import launch
        from unittest.mock import patch
        template = launch.PROJECT / 'explorer-display/magpie-hd.default.json'
        read_template = launch.read_json
        with patch.object(launch, 'read_json', side_effect=lambda _: read_template(template)):
            stable = launch.magpie_settings(Path('test'), True)['profiles'][1]
            explore = launch.magpie_settings(Path('test'), True, native_title=True)['profiles'][1]
        self.assertFalse(stable['captureTitleBar'])
        self.assertEqual(explore, dict(stable, captureTitleBar=True))

    def integrated_bar(self):
        b = self.bar
        b.foreground.return_value = b.source
        b.native_title = b.track_destination = True
        b.title_suppressed = b.maximize_pending = b.full = False
        b.suspended = None
        b.restore_pending = b.was_minimized = False
        b.fullscreen_toggle_until = 0
        b.shown = True
        b.show, b.post, b.send_hotkey = Mock(), Mock(), Mock(return_value=True)
        b.monitor_output, b.display_strip = Mock(), Mock()
        b.magpie = Mock(pid=202)
        b.api = {'IsZoomed': Mock(return_value=False),
                 'GetWindowLongW': Mock(return_value=0x10cf0000),
                 'SetWindowLongW': Mock(return_value=0x10cf0000)}
        b.win = lambda name, *args: b.api[name]
        return b

    def test_windowed_capture_never_adds_a_second_title(self):
        from ctypes.wintypes import RECT
        b = self.integrated_bar()
        for dpi, width, height in [(96, 940, 627), (120, 1175, 784), (144, 1410, 941)]:
            b.dpi = Mock(return_value=dpi)
            rect = RECT(-width, 0, 0, height)
            b.get_rect = lambda hwnd, out: ctypes.memmove(out, ctypes.byref(rect), ctypes.sizeof(rect))
            b.follow()
            self.assertFalse(b.shown)
        b.display_strip.assert_not_called()
        b.show.assert_called_once_with(b.caption, 0)

    def test_native_maximize_then_return_to_windowed(self):
        b = self.integrated_bar()
        b.api['IsZoomed'].return_value = True
        b.follow()
        b.follow()
        b.post.assert_called_once_with(b.source, 0x112, 0xf120, 0)
        b.api['IsZoomed'].return_value = False
        b.follow()
        b.send_hotkey.assert_called_once_with(0)
        b.api['SetWindowLongW'].assert_called_once_with(b.source, -16, 0x100f0000)
        b.full, b.fullscreen_toggle_until = True, 0
        b.api['GetWindowLongW'].return_value = 0x100f0000
        self.assertTrue(b.toggle_fullscreen())
        b.send_hotkey.assert_called_with(1)
        b.api['SetWindowLongW'].assert_called_with(b.source, -16, 0x10cf0000)
        self.assertFalse(b.title_suppressed)

    def test_failed_fullscreen_restores_native_title(self):
        b = self.integrated_bar()
        b.send_hotkey.return_value = False
        b.api['GetWindowLongW'].side_effect = [0x10cf0000, 0x100f0000]
        self.assertFalse(b.toggle_fullscreen())
        self.assertFalse(b.title_suppressed)
        b.api['SetWindowLongW'].assert_called_with(b.source, -16, 0x10cf0000)

    def test_replaced_source_window_keeps_its_style(self):
        b = self.integrated_bar()
        b.get_pid = lambda hwnd, ptr: setattr(ptr._obj, 'value', 999)
        self.assertFalse(b.toggle_fullscreen())
        b.api['SetWindowLongW'].assert_not_called()
        b.send_hotkey.assert_not_called()

    def test_f11_and_escape_are_single_edge_fullscreen_controls(self):
        b = self.bar
        b.iconic.return_value = False
        b.toggle_fullscreen = Mock()
        b.key = Mock(side_effect=lambda key: 0x8000 if key == 0x7A else 0)
        b.poll_shortcuts(30, 30, 1)
        b.poll_shortcuts(30, 30, 2)
        b.key = Mock(return_value=0)
        b.poll_shortcuts(30, 30, 3)
        b.full = True
        b.key = Mock(side_effect=lambda key: 0x8000 if key == 0x1B else 0)
        b.poll_shortcuts(30, 30, 4)
        b.poll_shortcuts(30, 30, 5)
        self.assertEqual(b.toggle_fullscreen.call_count, 2)
