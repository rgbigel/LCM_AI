"""Switch VS Code workspaces to their copies in Git_Repositories and keep their state.

Module: tools/lcm_workspace_switch.py
Purpose: VS Code keys chat history and window state by the workspace file location. This script
    carries that storage from a workspace file in <drive>:/VSCode-Workspaces to its copy in the
    Git_Repositories root.
Path: LCM_AI/tools/lcm_workspace_switch.py
Authors: Rolf, Claude (Anthropic)
Version: 10.8.0
Date: 2026-12-28 00:00:00
Implementation Choices (CRP-253):
    - The old workspace file and its storage are never changed; the new storage that VS Code created
      is kept aside as <name>.bak-<time> before the old one is copied over it.
    - VS Code is never closed by the script; it waits until the operator has closed it.
    - Standard library only.
Caveats: that VS Code accepts carried-over storage is expected, not proven; the old workspace file
    stays usable as the fallback. Run from a terminal outside VS Code.
"""

import argparse
import datetime
import json
import os
import shutil
import subprocess
import sys
import urllib.parse
from pathlib import Path

sys.stdout.reconfigure(encoding='utf-8')

ROOT = Path(__file__).resolve().parents[2]
OLD_DIR = Path(ROOT.anchor) / 'VSCode-Workspaces'
NAMES = ('Solution', 'One2MD')
APPS = ('Code - Insiders', 'Code')
MARKER = 'lcm_switched.txt'
LOG_DIR = ROOT / 'LCM_Inventory' / 'data' / 'logs' / 'lcm'


class Log:
    def __init__(self, enabled):
        self.path = None
        if enabled:
            LOG_DIR.mkdir(parents=True, exist_ok=True)
            stamp = datetime.datetime.now().strftime('%Y%m%d_%H%M%S')
            self.path = LOG_DIR / ('lcm_workspace_switch-' + stamp + '.log')

    def __call__(self, text):
        print(text)
        if self.path:
            now = datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')
            with open(self.path, 'a', encoding='utf-8', newline='\n') as handle:
                handle.write(now + ' ' + text + '\n')


def pause(text):
    answer = input(text + '\n  Press Enter to continue, or type q to stop: ')
    if answer.strip().lower() == 'q':
        raise KeyboardInterrupt


def confirm(text):
    return input(text + ' [y/N]: ').strip().lower() == 'y'


def path_key(value):
    """Comparable form of a file URI or a path."""
    if value.startswith('file:'):
        value = urllib.parse.unquote(urllib.parse.urlparse(value).path).lstrip('/')
    return os.path.normcase(os.path.normpath(value))


def storage_root(app):
    return Path(os.environ['APPDATA']) / app / 'User' / 'workspaceStorage'


def find_storage(app, workspace_file):
    """Storage folders of one workspace file, newest first."""
    root = storage_root(app)
    found = []
    if not root.is_dir():
        return found
    for folder in root.iterdir():
        meta = folder / 'workspace.json'
        if '.bak-' in folder.name or not meta.is_file():
            continue
        target = json.loads(meta.read_text(encoding='utf-8')).get('workspace')
        if target and path_key(target) == path_key(str(workspace_file)):
            found.append(folder)
    return sorted(found, key=lambda item: item.stat().st_mtime, reverse=True)


def running(app):
    image = app + '.exe'
    result = subprocess.run(['tasklist', '/FI', 'IMAGENAME eq ' + image, '/NH', '/FO', 'CSV'],
                            capture_output=True, text=True, errors='replace', check=True)
    return image.lower() in result.stdout.lower()


def wait_closed(log):
    while True:
        open_apps = [app for app in APPS if running(app)]
        if not open_apps:
            log('VS Code is closed.')
            return
        pause('Close ALL windows of: ' + ', '.join(open_apps) + ' (File > Exit).')


def size_mb(folder):
    return sum(item.stat().st_size for item in folder.rglob('*') if item.is_file()) / 1048576


def switched(new):
    """Whether this storage already received the old one: its marker, or a log line of an earlier run."""
    if (new / MARKER).is_file():
        return True
    needle = 'state copied to ' + new.name + ';'
    return any(needle in item.read_text(encoding='utf-8') for item in LOG_DIR.glob('lcm_workspace_switch-*.log'))


def carry(old, new):
    """Copy the old storage over the new one; keep the new one aside and its workspace.json."""
    stamp = datetime.datetime.now().strftime('%Y%m%d_%H%M%S')
    aside = new.with_name(new.name + '.bak-' + stamp)
    meta = (new / 'workspace.json').read_bytes()
    new.rename(aside)
    shutil.copytree(old, new)
    (new / 'workspace.json').write_bytes(meta)
    (new / MARKER).write_text(old.name + '\n', encoding='utf-8', newline='\n')
    return aside


def wanted_copy(name):
    """Content the copy should have, derived from the current original."""
    text = (OLD_DIR / (name + '.code-workspace')).read_text(encoding='utf-8')
    for spelling in (ROOT.as_posix(), str(ROOT).replace('\\', '\\\\')):
        text = text.replace('"path": "' + spelling + '"', '"path": "."')
    return text.replace('\r\n', '\n')


def refresh_copy(name, dry_run, log):
    copy = ROOT / (name + '.code-workspace')
    wanted = wanted_copy(name)
    if copy.is_file() and copy.read_text(encoding='utf-8').replace('\r\n', '\n') == wanted:
        log(name + ': the copy is up to date.')
    elif dry_run:
        log(name + ': the copy differs from the original (dry run, not changed).')
    elif confirm(name + ': the copy differs from the original. Take over the original?'):
        copy.write_text(wanted, encoding='utf-8', newline='\n')
        log(name + ': copy refreshed from the original.')
    else:
        log(name + ': copy left as it is.')


def open_command(app, workspace_file):
    command = 'code-insiders' if app == 'Code - Insiders' else 'code'
    return command + ' "' + str(workspace_file) + '"'


def switch(name, dry_run, log):
    old_file = OLD_DIR / (name + '.code-workspace')
    new_file = ROOT / (name + '.code-workspace')
    if not old_file.is_file():
        log(name + ': original not found, skipped.')
        return
    refresh_copy(name, dry_run, log)
    for app in APPS:
        old = find_storage(app, old_file)
        if not old:
            log(name + ' / ' + app + ': no stored state, nothing to carry over.')
            continue
        log('{} / {}: stored state {} ({:.1f} MB).'.format(name, app, old[0].name, size_mb(old[0])))
        done = find_storage(app, new_file)
        if done and switched(done[0]):
            log(name + ' / ' + app + ': already switched; not repeated (it would replace newer state with the old).')
            continue
        if dry_run:
            continue
        if not confirm('Carry this state over for ' + name + ' in ' + app + '?'):
            log(name + ' / ' + app + ': skipped by operator.')
            continue
        while not find_storage(app, new_file):
            pause('Open the COPY once, wait until the window has loaded, then close VS Code:\n    '
                  + open_command(app, new_file))
        wait_closed(log)
        new = find_storage(app, new_file)[0]
        aside = carry(old[0], new)
        log('{} / {}: state copied to {}; the fresh storage is kept as {}.'.format(name, app, new.name, aside.name))


def main():
    parser = argparse.ArgumentParser(
        description='Switch VS Code workspaces to their copies in Git_Repositories and keep chat history '
                    'and window state. Run from a terminal outside VS Code.')
    parser.add_argument('--dry-run', action='store_true', help='report only; change nothing')
    args = parser.parse_args()
    log = Log(not args.dry_run)
    try:
        if not args.dry_run:
            if os.environ.get('TERM_PROGRAM') == 'vscode':
                log('This is a VS Code terminal; it closes with VS Code. Run the script from Windows Terminal.')
                return 2
            pause('Before you start: finish or save running work and chats in VS Code.')
        for name in NAMES:
            switch(name, args.dry_run, log)
    except (KeyboardInterrupt, EOFError):
        log('Stopped by operator. Originals and their state are unchanged.')
        return 1
    if not args.dry_run:
        log('Done. Open the copies and check chat history and open editors. If something is missing, '
            'open the original in ' + str(OLD_DIR) + ' instead.')
        log('Log: ' + str(log.path))
    return 0


if __name__ == '__main__':
    sys.exit(main())
