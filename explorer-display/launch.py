from pathlib import Path
import ctypes as c
from ctypes import wintypes as w
import json
import msvcrt
import os
import re
import subprocess
import sys
import time
import uuid
from contextlib import suppress


PROJECT = Path(__file__).resolve().parents[1]
AIR = Path('D:/Codex/Tools/AIR-Runtime-30.0.0.107')
TOOLS = Path('D:/Codex/Tools/Zaomeng4-Explorer-HD')
AIR_ENTRY = TOOLS / 'air-entry/adl.exe'
MAGPIE = TOOLS / 'magpie'
DESCRIPTOR = 'ZaomengExploreQuality.xml'
SOURCE_CLASS = 'ApolloRuntimeContentWindow'
SOURCE_TITLE = '造梦西游4 · 探索版'
ORIGINAL_TITLE = '造梦西游4独立开发版'
MAGPIE_CLASS = 'Window_Magpie_967EB565-6F73-4E94-AE53-00CC42592A22'
user32 = c.WinDLL('user32', use_last_error=True)


def api(name, result, *args):
    fn = getattr(user32, name)
    fn.restype = result
    fn.argtypes = args
    return fn


api('SetProcessDpiAwarenessContext', w.BOOL, w.HANDLE)(w.HANDLE(-4))
find_window = api('FindWindowW', w.HWND, w.LPCWSTR, w.LPCWSTR)
visible = api('IsWindowVisible', w.BOOL, w.HWND)
get_pid = api('GetWindowThreadProcessId', w.DWORD, w.HWND, c.POINTER(w.DWORD))
get_window = api('GetWindow', w.HWND, w.HWND, w.UINT)
client_rect = api('GetClientRect', w.BOOL, w.HWND, c.POINTER(w.RECT))
client_to_screen = api('ClientToScreen', w.BOOL, w.HWND, c.POINTER(w.POINT))
outer_rect = api('GetWindowRect', w.BOOL, w.HWND, c.POINTER(w.RECT))
dpi = api('GetDpiForWindow', w.UINT, w.HWND)
dpi_context = api('GetWindowDpiAwarenessContext', w.HANDLE, w.HWND)
awareness = api('GetAwarenessFromDpiAwarenessContext', c.c_int, w.HANDLE)
set_window_pos = api('SetWindowPos', w.BOOL, w.HWND, w.HWND, w.INT, w.INT, w.INT, w.INT, w.UINT)
send_timeout = api('SendMessageTimeoutW', c.c_size_t, w.HWND, w.UINT, c.c_size_t,
                   c.c_ssize_t, w.UINT, w.UINT, c.POINTER(c.c_size_t))
hung = api('IsHungAppWindow', w.BOOL, w.HWND)


class MonitorInfo(c.Structure):
    _fields_ = [('size', w.DWORD), ('monitor', w.RECT), ('work', w.RECT), ('flags', w.DWORD)]


def center_source(hwnd, fallback=False):
    info = MonitorInfo()
    info.size = c.sizeof(info)
    monitor = api('MonitorFromWindow', w.HANDLE, w.HWND, w.DWORD)(hwnd, 2)
    read_monitor = api('GetMonitorInfoW', w.BOOL, w.HANDLE, c.POINTER(MonitorInfo))
    outer = w.RECT()
    if read_monitor(monitor, c.byref(info)) and outer_rect(hwnd, c.byref(outer)):
        work = info.work
        width, height = outer.right - outer.left, outer.bottom - outer.top
        flags = 0x0015
        if fallback:
            client = describe(hwnd)
            if ((client['width'], client['height']) != (940, 590)
                    or api('IsZoomed', w.BOOL, w.HWND)(hwnd)
                    or api('IsIconic', w.BOOL, w.HWND)(hwnd)):
                return  # The user already resized, maximized or minimized it.
            width += min(252, max(0, work.right - work.left - width))
            height += min(159, max(0, work.bottom - work.top - height))
            flags = 0x0014
        x = work.left + max(0, (work.right - work.left - width) // 2)
        y = work.top + max(0, (work.bottom - work.top - height) // 2)
        set_window_pos(hwnd, None, x, y, width, height, flags)


def window_pid(hwnd):
    value = w.DWORD()
    if hwnd:
        get_pid(hwnd, c.byref(value))
    return value.value


def describe(hwnd):
    rect = w.RECT()
    if not client_rect(hwnd, c.byref(rect)):
        raise c.WinError(c.get_last_error())
    origin = w.POINT()
    if not client_to_screen(hwnd, c.byref(origin)):
        raise c.WinError(c.get_last_error())
    width, height = rect.right, rect.bottom
    return dict(pid=window_pid(hwnd), dpi=dpi(hwnd), awareness=awareness(dpi_context(hwnd)),
                width=width, height=height, left=origin.x, top=origin.y)


def await_value(fn, timeout, process):
    until = time.monotonic() + timeout
    while time.monotonic() < until and process.poll() is None:
        result = fn()
        if result:
            return result
        time.sleep(.15)


def start_windowed(game, hwnd, magpie, capture_window, state):
    from window_bar import session_command
    foreground = api('GetForegroundWindow', w.HWND)
    key = api('GetAsyncKeyState', c.c_short, w.INT)
    iconic = api('IsIconic', w.BOOL, w.HWND)
    enabled = api('IsWindowEnabled', w.BOOL, w.HWND)
    # Loading AIR can answer one WM_NULL between several long menu tasks.
    # Require consecutive quick responses. Time spent in another app does
    # not consume the retry budget and must not trigger a resize or shortcut.
    since = None
    samples = 0
    remaining = 18.0
    while game.poll() is None and magpie.poll() is None and remaining > 0:
        if capture_window():
            return False
        if window_pid(hwnd) != game.pid:
            return False
        if foreground() != hwnd or iconic(hwnd) or not enabled(hwnd):
            since, samples = None, 0
            time.sleep(.2)
            continue
        start = time.monotonic()
        result = c.c_size_t()
        ok = not hung(hwnd) and send_timeout(hwnd, 0, 0, 0, 2, 160, c.byref(result))
        now = time.monotonic()
        if not ok or now - start > .2 or foreground() != hwnd:
            since, samples = None, 0
        else:
            if since is None:
                since = now
            samples += 1
            if now - since >= 1.1 and samples >= 6 and not any(key(k) & 0x8000 for k in (1, 2, 4)):
                shape = describe(hwnd)
                if (shape['width'], shape['height']) != (940, 590):
                    raise RuntimeError('源窗口尺寸已改变，保留当前尺寸。')
                # The shortcut toggles scaling. Never resend for a pending
                # output, even one that isn't visible yet.
                if capture_window():
                    return False
                if session_command(api, game, hwnd, magpie, 1):
                    state.setdefault('readySamples', []).append(samples)
                    return True
                since, samples = None, 0
        time.sleep(.12)
        remaining -= time.monotonic() - start
    return False


def read_json(path):
    return json.loads(path.read_text(encoding='utf-8-sig'))


def write_json(path, data):
    temporary = path.with_suffix('.tmp')
    temporary.write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
    temporary.replace(path)


def say(message):
    print(message, flush=True)


def existing_magpie():
    tasklist = Path(os.environ['SystemRoot']) / 'System32/tasklist.exe'
    result = subprocess.run([str(tasklist), '/FI', 'IMAGENAME eq Magpie.exe', '/FO', 'CSV', '/NH'],
                            check=True, timeout=8, stdout=subprocess.PIPE,
                            creationflags=subprocess.CREATE_NO_WINDOW)
    return b'"magpie.exe"' in result.stdout.lower()


def magpie_settings(run, explore=False, native_title=False):
    source = PROJECT / 'explorer-display/magpie-hd.default.json'
    custom = source.with_name('magpie-hd.local.json')
    config = read_json(custom if custom.is_file() else source)
    for profile in config['profiles']:
        profile['screenshotsDir'] = str(run)
    config['profiles'][1]['pathRule'] = str(AIR_ENTRY)
    if native_title:
        config['profiles'][1]['captureTitleBar'] = True
    if explore:
        # Magpie otherwise starts scaling on a foreground transition every
        # 50 ms, possibly between the user's physical mouse down and up.
        config['profiles'][1]['autoScale'] = 0
    for profile in config['profiles']:
        profile['windowedInitialToolbarState'] = 0  # The launcher supplies its own title bar.
        profile['fullscreenInitialToolbarState'] = 0 if explore else 2  # Explorer uses its AIR-owned strip.
    return config


def configure_magpie(run, explore=False, native_title=False):
    write_json(MAGPIE / 'config/config.json', magpie_settings(run, explore, native_title))


def idle_magpie(app, profile, modern_window, native_title=False):
    if modern_window and profile == 'play' and app == PROJECT / '造梦西游4':
        try:
            from magpie_session import borrow_idle
            def settings(session, modern):
                return magpie_settings(session, modern, native_title)
            proc = borrow_idle(app, MAGPIE, settings, read_json, api, window_pid, MAGPIE_CLASS)
            if proc:
                return proc
        except (ImportError, OSError, ValueError, KeyError, IndexError, TypeError):
            pass  # An unknown process or stale metadata cannot be used safely.
    raise RuntimeError('已有其他或正在使用的 Magpie，无法安全复用。')


def selected_build(project, version):
    source = (project / 'Start-Game.cs').read_text(encoding='utf-8-sig')
    constant = {"stable": "StableGameFile", "explore": "ExplorerGameFile"}[version]
    match = re.search(r'private const string ' + constant + r' = "(game-[a-f0-9]{16}\.swf)";', source)
    if not match:
        raise RuntimeError('无法从 Start-Game.cs 确认所选游戏版本的文件名。')
    return match.group(1)


def explore_descriptor(template, session):
    # AIR reads these capabilities once, before the first HWND exists.
    xml = template.read_text(encoding='utf-8-sig')
    for tag in ('maximizable', 'resizable'):
        xml = xml.replace(f'<{tag}>false</{tag}>', f'<{tag}>true</{tag}>')
    descriptor = session / 'Explore.xml'
    descriptor.write_text(xml, encoding='utf-8')
    return descriptor


def run(mode, project=PROJECT, descriptor=DESCRIPTOR, profile='play', steps=(), version='explore'):
    if mode not in ('hd', 'native'):
        raise ValueError('只支持 hd 或 native。')
    app = project / '造梦西游4'
    game_file = selected_build(project, version)
    # Round six promotes the resizable AIR/HD path with the game, including stable.
    modern_window = game_file != 'game-a8094f3a99e03941.swf'

    native_title = modern_window and version == "explore"
    adl = AIR_ENTRY if mode == 'hd' else AIR / 'bin/adl.exe'
    for path in (adl, AIR / 'runtime', app / descriptor, app / game_file, app / 'launcher.swf'):
        if not path.exists():
            raise FileNotFoundError(f'缺少启动文件 {path}')
    for folder in ('sessions', 'test-data'):
        (app / folder).mkdir(exist_ok=True)

    # Both display modes use the same app and profile. Serialize these two entry points.
    with (app / 'sessions/explorer-display.lock').open('a+b') as lock:
        lock.seek(0)
        try:
            msvcrt.locking(lock.fileno(), msvcrt.LK_NBLCK, 1)
        except OSError as error:
            raise RuntimeError('探索版画质入口正在运行，请先退出当前游戏。') from error
        if any(find_window(SOURCE_CLASS, title) for title in (SOURCE_TITLE, ORIGINAL_TITLE)):
            raise RuntimeError('已有独立开发版游戏窗口，请先正常退出，避免两次启动同时写档。')
        session = app / 'sessions' / ('run-' + uuid.uuid4().hex[:12])
        session.mkdir()
        state = dict(mode=mode, version=version, game=game_file, app=str(app), profile=profile, capture=False)
        report = session / 'explorer-display.json'
        write_json(report, state)
        label = '正式版' if version == 'stable' else '探索版'
        say(f'正在启动{label} {game_file}')
        say(f'本次会话 {session}')
        env = dict(os.environ, __COMPAT_LAYER='HIGHDPIAWARE')
        if modern_window:
            descriptor = explore_descriptor(app / descriptor, session)
        args = [str(adl), '-runtime', str(AIR / 'runtime'), '-nodebug', str(app / descriptor),
                str(app), '--', session.name, game_file, profile,
                json.dumps(steps, ensure_ascii=False, separators=(',', ':'))]
        game = magpie = borrowed = None
        try:
            with (session / 'air-output.log').open('wb') as log:
                game = subprocess.Popen(args, cwd=app, env=env, stdout=log, stderr=subprocess.STDOUT,
                                        creationflags=subprocess.CREATE_NO_WINDOW)

                def source_window():
                    hwnd = find_window(SOURCE_CLASS, SOURCE_TITLE)
                    if hwnd and window_pid(hwnd) == game.pid and visible(hwnd):
                        shape = describe(hwnd)
                        if (shape['width'], shape['height']) == (940, 590) or (modern_window and min(shape['width'], shape['height']) > 0):
                            return hwnd

                hwnd = await_value(source_window, 18, game)
                if not hwnd:
                    raise RuntimeError('没有找到本次启动的探索版窗口。')
                center_source(hwnd)
                state['source'] = describe(hwnd)
                say(label + '源画面 {width}×{height}'.format(**state['source']))
                write_json(report, state)

                if mode == 'hd':
                    try:
                        immediate_fallback = False
                        if existing_magpie():
                            immediate_fallback = True
                            borrowed = idle_magpie(app, profile, modern_window, native_title)
                            immediate_fallback = False
                        if (state['source']['width'], state['source']['height']) != (940, 590):
                            raise RuntimeError('源客户区未保持 940×590。')
                        events = session / 'events.log'

                        def initialized():
                            return events.is_file() and b'read save exists=' in events.read_bytes()

                        if not await_value(initialized, 28, game):
                            raise RuntimeError('在规定时间内未检测到游戏存档初始化。')
                        def responsive():
                            result = c.c_size_t()
                            return not hung(hwnd) and send_timeout(hwnd, 0, 0, 0, 2, 400, c.byref(result))

                        def capture_window():
                            target = find_window(MAGPIE_CLASS, None)
                            if (target and window_pid(target) == magpie.pid
                                    and get_window(target, 4) == hwnd):
                                return target

                        def scaled_window():
                            target = capture_window()
                            if target and visible(target):
                                return target

                        for attempt in range(2):
                            # Save I/O completes before some of AIR's menu work. Give the window
                            # time to process it before Magpie checks whether the source is hung.
                            time.sleep(2)
                            if not await_value(responsive, 12, game):
                                raise RuntimeError('游戏窗口暂未响应，无法接入高清。')
                            if borrowed:
                                if attempt and capture_window():
                                    scaled = await_value(scaled_window, 6, game)
                                    break
                                if not borrowed.available_for(None):
                                    raise RuntimeError('原有 Magpie 已退出或正在使用。')
                                magpie = borrowed
                                state['borrowed_magpie_pid'] = magpie.pid
                                say('等待源窗口稳定后重试高清。' if attempt else '复用本项目上次留下的空闲高清进程。')
                            else:
                                if existing_magpie():
                                    raise RuntimeError('启动期间出现其他 Magpie。')
                                configure_magpie(session, modern_window, native_title)
                                magpie = subprocess.Popen([str(MAGPIE / 'Magpie.exe'), '-t'], cwd=MAGPIE,
                                                          creationflags=subprocess.CREATE_NO_WINDOW)

                            if modern_window:
                                sent = start_windowed(game, hwnd, magpie, capture_window, state)
                                state['startCommand'] = state.get('startCommand', False) or sent
                                state['capture_attempts'] = attempt + 1
                                write_json(report, state)
                            scaled = await_value(scaled_window, 6 if modern_window and not attempt else 12, game)
                            if scaled:
                                state['capture_attempts'] = attempt + 1
                                break
                            if borrowed:
                                # A delivered shortcut may still fail (Magpie error 5).
                                # Retry once with the same process, never restart it.
                                if game.poll() is not None or borrowed.poll() is not None:
                                    break
                                continue
                            if magpie.poll() is None:
                                magpie.terminate()
                                magpie.wait(timeout=8)
                            if game.poll() is not None:
                                break
                        if not scaled:
                            raise RuntimeError('未找到与本次探索版窗口关联的 Magpie 输出。')
                        state['output'] = describe(scaled)
                        state['capture'] = True
                        say('高清已接入。Magpie 输出窗口 {width}×{height}'.format(**state['output']))
                    except (OSError, RuntimeError, ValueError, KeyError, IndexError, TypeError,
                            subprocess.SubprocessError) as error:
                        state['hd_warning'] = str(error)
                        say(f'高清未接入，继续使用原画。{error}')
                        if magpie and not borrowed and magpie.poll() is None:
                            magpie.terminate()
                            magpie.wait(timeout=8)
                        if modern_window and game.poll() is None and window_pid(hwnd) == game.pid:
                            # Only use the large compatibility window if another
                            # Magpie blocks HD immediately, never after waiting.
                            if immediate_fallback:
                                center_source(hwnd, fallback=True)
                            state['fallback'] = describe(hwnd)
                write_json(report, state)
                if state['capture']:
                    try:
                        from window_bar import WindowBar
                        controls = WindowBar(api, hwnd, game, magpie, scaled_window, capture_window,
                                             explore=modern_window, track_destination=version == "explore",
                                             native_title=native_title)
                        if modern_window:
                            state['activation'] = controls.activation
                        state['controls'] = True
                        write_json(report, state)
                        state['game_exit'] = controls.wait()
                    except (ImportError, OSError, RuntimeError) as error:
                        state['controls_warning'] = str(error)
                        say(f'窗口栏未接入，可按 Alt+F4 退出。{error}')
                if 'game_exit' not in state:
                    state['game_exit'] = game.wait()
            if (session / 'result.json').is_file():
                state['result'] = read_json(session / 'result.json')
            if state['game_exit']:
                raise RuntimeError(f"AIR 退出码 {state['game_exit']}，请查看本次会话记录。")
        finally:
            for proc in (None if borrowed else magpie, game):
                if proc and proc.poll() is None:
                    with suppress(OSError, subprocess.TimeoutExpired):
                        proc.terminate()
                        proc.wait(timeout=8)
            if borrowed:
                borrowed.close()
            elif magpie:
                state['magpie_exited'] = magpie.poll() is not None
            write_json(report, state)
    return session


if __name__ == '__main__':
    try:
        run(sys.argv[1], version=sys.argv[2] if len(sys.argv) > 2 else 'explore')
    except (ValueError, IndexError, KeyError, OSError, RuntimeError) as error:
        say(str(error))
        sys.exit(1)
