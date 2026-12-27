"""No desktop input, real Magpie commands or player files."""
import sys
import tempfile
import unittest
from contextlib import ExitStack
from pathlib import Path
from unittest.mock import Mock, patch

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'explorer-display'))
import launch
import magpie_session as ms
import window_bar


class SessionTests(unittest.TestCase):
    def setUp(self):
        stack = ExitStack()
        self.addCleanup(stack.close)
        self.patch = lambda module, key, **kw: stack.enter_context(patch.object(module, key, **kw))
        self.root = Path(stack.enter_context(tempfile.TemporaryDirectory()))
        self.app = self.root / '造梦西游4'
        self.old = self.app / 'sessions/run-123456789abc'
        self.old.mkdir(parents=True)
        self.magpie = self.root / 'magpie'
        self.config = self.magpie / 'config/config.json'
        self.config.parent.mkdir(parents=True)
        self.settings = launch.magpie_settings(self.old, True)
        launch.write_json(self.config, self.settings)
        self.patch(launch, 'PROJECT', new=self.root)
        self.patch(launch, 'MAGPIE', new=self.magpie)
        self.patch(launch, 'magpie_settings', return_value=self.settings)
        launch.write_json(self.old / 'explorer-display.json',
                          dict(app=str(self.app), mode='hd', profile='play', source=dict(pid=99)))
        launch.write_json(self.old / 'result.json', dict(entry='Preload'))
        self.patch(ms, '_open', return_value=123)
        self.close = self.patch(ms, '_close')
        self.patch(ms, '_wait', return_value=258)
        self.old_exited = self.patch(ms, 'previous_air_exited', return_value=True)
        self.identity = self.patch(ms.BorrowedMagpie, 'matches', return_value=True)
        self.patch(launch, 'window_pid', side_effect=lambda h: 55 if h==10 else 77)
        self.other_output = False
        def find(parent, prev, cls, title):
            if prev:
                return None
            return 20 if cls=='Magpie_Hotkey' else (30 if self.other_output else None)
        def name(hwnd, buf, size):
            buf.value = launch.MAGPIE_CLASS
            return len(buf.value)
        self.api = dict(FindWindowExW=find, GetClassNameW=name, GetWindow=lambda h, rel: 999)
        self.patch(launch, 'api', side_effect=lambda key,*args:self.api.get(key))

    def idle(self):
        return launch.idle_magpie(self.app, 'play', True)

    def test_idle_only(self):
        proc = self.idle()
        self.assertEqual(proc.pid, 77)
        self.other_output = True
        self.assertFalse(proc.available_for(10))
        proc.close()
        self.close.assert_called_once_with(123)
        self.assertRaises(RuntimeError, self.idle)

    def test_output_changes_before_command(self):
        proc = self.idle()
        game = Mock(pid=55)
        game.poll.return_value = None
        send = Mock(return_value=1)
        self.api.update(GetWindowThreadProcessId=lambda h,p:setattr(p._obj,'value',launch.window_pid(h)),
                        GetForegroundWindow=lambda:10, IsWindowEnabled=lambda h:True,
                        IsIconic=lambda h:False, SendMessageTimeoutW=send)
        self.assertTrue(window_bar.session_command(launch.api, game, 10, proc, 1))
        self.other_output = True
        self.assertFalse(window_bar.session_command(launch.api, game, 10, proc, 1))
        send.assert_called_once()
        proc.close()

    def test_border_belongs_to_this_capture_only(self):
        proc = self.idle()
        classes = {30:launch.MAGPIE_CLASS, 31:'Magpie_ScalingBorderHelper'}
        owners = {30:10,31:30}
        def name(h, buf, size):
            buf.value = classes[h]
            return len(buf.value)
        self.api.update(FindWindowExW=lambda parent,prev,*a:{None:31,31:30}.get(prev),
                        GetClassNameW=name, GetWindow=lambda h,rel:owners[h],
                        IsWindowVisible=lambda h:True)
        self.assertTrue(proc.available_for(10))
        self.assertFalse(proc.available_for(None))
        owners[31] = 10
        self.assertFalse(proc.available_for(10))
        owners[31] = 30
        owners[30] = 99
        self.assertFalse(proc.available_for(10))
        owners[30] = 10
        classes[31] = 'Magpie_Main'
        self.assertFalse(proc.available_for(10))
        proc.close()

    def test_foreign_or_live(self):
        self.identity.return_value = False
        self.assertRaises(RuntimeError, self.idle)
        self.identity.return_value = True
        self.old_exited.return_value = False
        self.assertRaises(RuntimeError, self.idle)
        self.old_exited.return_value = True
        self.config.write_text('{"profiles":[{},{"screenshotsDir":"elsewhere"}]}',encoding='utf8')
        self.assertRaises(RuntimeError, self.idle)
        self.assertRaises(RuntimeError, launch.idle_magpie, self.app, 'test', True)

    def start(self, captured, retry=False):
        game = Mock(pid=55)
        def start(args, **kwargs):
            (self.app / 'sessions' / args[7] / 'events.log').write_bytes(b'read save exists=false')
            return game
        spawn = self.patch(launch.subprocess, 'Popen', side_effect=start)
        self.patch(launch, 'AIR_ENTRY', new=self.config)
        self.patch(launch, 'AIR', new=self.root)
        (self.root / 'runtime').mkdir()
        for file in (launch.DESCRIPTOR, 'game.swf', 'launcher.swf'):
            (self.app / file).touch()
        self.patch(launch,'selected_build',return_value='game.swf')
        self.patch(launch,'existing_magpie',return_value=True)
        configure = self.patch(launch,'configure_magpie')
        self.patch(launch,'say')
        self.patch(launch,'time')
        center = self.patch(launch,'center_source')
        self.patch(launch,'describe',return_value=dict(width=940,height=590,pid=55))
        self.patch(launch,'find_window',return_value=None)
        command = self.patch(launch,'start_windowed',return_value=True)
        results = [10, True, True]
        if retry or not captured:
            results.extend([None, True])
        results.append(30 if captured else None)
        self.patch(launch,'await_value',side_effect=results)
        bar = self.patch(window_bar, 'WindowBar').return_value
        bar.activation = {}
        bar.wait.return_value = 0
        game.wait.return_value = 0
        game.poll.side_effect = [None,0] if captured and retry else ([0] if captured else [None,None,None,0])
        report = launch.read_json(launch.run('hd',self.root) / 'explorer-display.json')
        self.assertEqual(report['capture'],captured)
        self.assertEqual(command.call_count,1 if captured and not retry else 2)
        self.assertEqual(report['capture_attempts'],command.call_count)
        game.terminate.assert_not_called()
        center.assert_called_once_with(10)
        self.assertEqual(report['borrowed_magpie_pid'],77)
        self.assertNotIn('magpie_exited',report)
        self.close.assert_called_once_with(123)
        spawn.assert_called_once()
        configure.assert_not_called()

    def test_start_requires_continuous_responses_and_foreground(self):
        game = Mock(pid=55)
        game.poll.return_value = None
        magpie = Mock()
        magpie.poll.return_value = None
        clock = self.patch(launch,'time')
        elapsed = [0.]
        clock.monotonic.side_effect = lambda:elapsed[0]
        clock.sleep.side_effect = lambda delay:elapsed.__setitem__(0,elapsed[0]+delay)
        self.api.update(GetForegroundWindow=lambda:10 if elapsed[0]>22 else 90,
                        IsIconic=lambda h:False, IsWindowEnabled=lambda h:True,
                        GetAsyncKeyState=lambda k:0)
        self.patch(launch,'hung',return_value=False)
        self.patch(launch,'describe',return_value=dict(width=940,height=590))
        check = self.patch(launch,'send_timeout',side_effect=lambda *a:not 22.6<elapsed[0]<23.5)
        send = self.patch(window_bar,'session_command',return_value=True)
        state = {}
        self.assertTrue(launch.start_windowed(game,10,magpie,lambda:None,state))
        self.assertGreaterEqual(elapsed[0],24.6)
        self.assertGreaterEqual(state['readySamples'][0],6)
        self.assertGreater(check.call_count,state['readySamples'][0])
        self.assertFalse(launch.start_windowed(game,10,magpie,lambda:30,state))
        send.assert_called_once()

    def test_reuse_and_exit(self):
        self.start(True)

    def test_reuse_succeeds_on_second_attempt(self):
        self.start(True, retry=True)

    def test_reuse_timeout_leaves_process_alive(self):
        self.start(False)
