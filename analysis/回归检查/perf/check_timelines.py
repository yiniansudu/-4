"""Read-only audit of the SWFs approved for StillFrames. Never regenerates hints."""

import hashlib
import re
import sys
import zlib
from pathlib import Path

PROJECT = Path(__file__).resolve().parents[3]
# A different asset needs a new inspection of frame scripts and nested symbols first.
INSPECTED = {
    "3001/1": "eb5545345ef1220400ef0dbcf6d1269119750e3417413a95f33ce0a20fce0303",
    "3002/1": "40faf477d27b4aceae3d0d98253b7ca6938b77022270f76d21eea7b3e73ef6a3",
    "3004/1": "af1da2533bf6a885e51ac2a1c6d0005ff83dca86fcbecc271deaa7b1f6dbd4b6",
    "3006/1V1": "d9ef21c0a43080c89078504c05928275ae729dfcba2966395a3f8bfaeac88e7d",
    "1001500/1": "605d3c6461e3d23a48cbcedc52ec7264e5751848cfb469352bb2d6708b6f2be0",
    "3506/1V490": "d91dcc08f86e8b808991308c830f3c085485d2a3e8172646bc0eab4f0dc275a3",
}


def u16(block, offset=0):
    assert offset + 2 <= len(block)
    return int.from_bytes(block[offset : offset + 2], "little")


def tags(block, start):
    while start < len(block):
        kind, size = divmod(u16(block, start), 64)
        data = start + 2
        if size == 63:
            assert data + 4 <= len(block)
            size = int.from_bytes(block[data : data + 4], "little")
            data += 4
        end = data + size
        assert end <= len(block)
        yield kind, block[data:end], data, end
        if kind == 0:
            assert size == 0 and end == len(block)
            return
        start = end
    raise ValueError("SWF 缺少 End 标签")


def static_children(symbol, definitions, ancestors=()):
    """Whitelist the display instructions in these inspected SWFs, not arbitrary Animate content."""
    if symbol in ancestors or symbol not in definitions:
        raise ValueError(f"循环或未知的子图 {symbol}")
    kind, body = definitions[symbol]
    if kind in (2, 32, 35, 36, 83):  # DefineShape, bitmap
        return
    if kind != 39 or (ancestors and u16(body, 2) != 1):
        raise ValueError(f"子图可能有独立动画 {symbol}")
    for cmd, data, *_ in tags(body, 4):
        if cmd in (0, 1, 28):  # End, ShowFrame, RemoveObject2
            continue
        # Only PlaceObject2 and PlaceObject3 with no clip actions or dynamic class.
        if (
            cmd not in (26, 70)
            or not data
            or data[0] & 0x80
            or (cmd == 70 and (len(data) < 2 or data[1] & 0x18))
        ):
            raise ValueError(f"未经核对的时间轴指令 {symbol}/{cmd}")
        if data[0] & 2:
            child = u16(data, 3 if cmd == 26 else 4)
            static_children(child, definitions, ancestors + (symbol,))


def inspect(raw, required=(), *, vectors=False):
    if raw[:3] == b"CWS":
        raw = b"FWS" + raw[3:8] + zlib.decompress(raw[8:])
    assert raw[:3] == b"FWS" and len(raw) == int.from_bytes(raw[4:8], "little")
    # Preserve headers and character IDs. Only 2001 also skips static shape artwork.
    key = hashlib.md5(usedforsecurity=False)
    kept = 0
    names = {}
    clips = {}
    definitions = {}
    for tag, data, pos, end in tags(raw, 12 + (5 + 4 * (raw[8] >> 3) + 7) // 8):
        if (tag in (35, 36) or vectors and tag in (2, 22, 32, 83)) and len(data) > 2:
            key.update(raw[kept : pos + 2])
            kept = end
        if tag in (2, 22, 32, 35, 36, 39, 83):
            assert u16(data) not in definitions
            definitions[u16(data)] = (tag, data)
        if tag == 76:
            i = 2
            for _ in range(u16(data)):
                stop = data.index(b"\0", i + 2)
                names[u16(data, i)] = data[i + 2 : stop].decode("utf-8")
                i = stop + 1
            assert i == len(data)
        if tag == 39:
            previous = False
            mask = ""
            for cmd, *_ in tags(data, 4):
                if cmd == 1:
                    mask += "1" if previous else "0"
                previous = cmd == 1
            assert len(mask) == u16(data, 2)
            clips[u16(data)] = mask
    key.update(raw[kept:])
    for name in required:
        (sid,) = (k for k in clips if names.get(k) == name)
        static_children(sid, definitions)
    return len(raw), key.hexdigest(), {names[k]: v for k, v in clips.items() if k in names}


# This is a separate, version-specific check. Animated children still fail static_children.
ROLE = "2001/1V500_1"
ROLE_HASH = "7b2978d9d84bcbfd56d7459a3d74edccc96d929e04bb769898a867d7589d74a3"
EFFECTS = {
    "effect5_1": (516, "FRESH_EFFECT", 7, 31, 20),
    "effect5": (517, "DEFAULT_EFFECT", 1, 120, 115),
}


def initial_chain(symbol, definitions, seen=()):
    """Count only children on frame one. Runtime verifies every node and playhead anew."""
    assert symbol not in seen
    kind, body = definitions[symbol]
    if kind in (2, 22, 32, 83):
        return 1
    assert kind == 39 and u16(body, 2) in (1, 47)
    children = []
    for tag, data, *_ in tags(body, 4):
        if tag == 1:
            break
        if tag == 43:  # frame label
            continue
        assert tag in (26, 70) and data[0] & 2 and not data[0] & 0x80
        assert tag != 70 or not data[1] & 0x18
        children.append(u16(data, 3 if tag == 26 else 4))
    else:
        raise ValueError("未找到子剪辑第 1 帧")
    (child,) = children
    return 1 + initial_chain(child, definitions, seen + (symbol,))


def default_parts(symbol, definitions, groups):
    """All parts placed on frame 1. The other commands must only move existing depths."""
    slots = {}
    first = True
    for cmd, data, *_ in tags(definitions[symbol][1], 4):
        if cmd == 1:
            first = False
            continue
        if cmd == 0:
            break
        assert cmd in (26, 70) and not data[0] & 0x80
        assert cmd != 70 or not data[1] & 0x18
        pos = 3 if cmd == 26 else 4
        depth = u16(data, pos - 2)
        if first:
            assert data[0] & 3 == 2 and depth not in slots
            slots[depth] = u16(data, pos)
        else:
            assert data[0] & 3 == 1 and depth in slots
    assert len(slots) == 15 * groups
    assert sum(initial_chain(child, definitions) for child in slots.values()) == 31 * groups


def audit_role(project, body):
    raw = (project / "造梦西游4/assets/man" / (ROLE + ".swf")).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == ROLE_HASH
    length, key, masks = inspect(raw, vectors=True)
    assert "assets/man/" + ROLE + ".swf" in body and f'matches(item,{length},"{key}",true)' in body
    if raw[:3] == b"CWS":
        raw = b"FWS" + raw[3:8] + zlib.decompress(raw[8:])
    definitions = {
        u16(data): (tag, data)
        for tag, data, *_ in tags(raw, 12 + (5 + 4 * (raw[8] >> 3) + 7) // 8)
        if tag in (2, 22, 32, 39, 83)
    }
    for name, (sid, field, groups, size, ones) in EFFECTS.items():
        (hint,) = re.findall(r"const " + field + r':String = "([01]+)";', body)
        assert hint == masks[name] and len(hint) == size and hint.count("1") == ones
        assert definitions[sid][0] == 39 and u16(definitions[sid][1], 2) == size
        default_parts(sid, definitions, groups)
    print("已单独核对 2001 默认外观指令、初始子图与提示", *EFFECTS)


def approved_tables(body):
    records = re.findall(
        r'case "assets/man/([^"]+)\.swf":\s*return matches\(item,(\d+),"([0-9a-f]+)"\) \? \{([^}]+)\} : null;',
        body,
    )
    assert len(records) == len(INSPECTED) and {x[0] for x in records} == set(INSPECTED)
    return records


def audit(project, source):
    body = source.read_text(encoding="utf-8")
    records = approved_tables(body)
    count = frames = still = 0
    for path, size, expected, table in records:
        raw = (project / "造梦西游4/assets/man" / (path + ".swf")).read_bytes()
        assert hashlib.sha256(raw).hexdigest() == INSPECTED[path], path
        length, key, clips = inspect(raw, re.findall(r'"([^"]+)":"[01]+"', table))
        assert (length, key) == (int(size), expected), path
        for field in table.split(","):
            name, mask = re.fullmatch(r'"([^"]+)":"([01]+)"', field.strip()).groups()
            assert clips[name] == mask and not name.startswith(("ab_", "hb_", "ride_")), (path, name)
            count += 1
            frames += len(mask)
            still += mask.count("1")
    assert (count, frames, still) == (36, 1458, 853)
    audit_role(project, body)
    print(f"已核对 {len(records)} 个素材、{count} 段动画、{frames} 个时间轴位置和 {still} 个静帧标记")


if __name__ == "__main__":
    if not __debug__:
        sys.exit("需要启用断言")
    audit(PROJECT, PROJECT / "analysis/AS3Project/src/com/game/engine/utils/StillFrames.as")
