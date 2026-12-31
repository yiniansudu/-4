"""只读校验关卡怪物动作表，资源变化时拒绝沿用旧提示。"""
import hashlib
import re
import zlib
from pathlib import Path

ASSETS = "3472/1 3601/1V1 4097/1 3308/1 3320/1 3357/1 3356/1 3399/1 3501/1 3540/1 3566/1V1 3583/1 3371/1 3372/1 3542/1 3563/1".split()
ASSETS += "3353/1V1 3401/1 3409/1_V435 3481/1 3499/1 3367/1 3400/1 3408/1 3484/1 3487/1".split()


def number(data, pos=0):
    if len(data) < pos+2:
        raise ValueError("标签截断")
    return int.from_bytes(data[pos:pos+2],"little")


def tags(data, i):
    while i < len(data):
        kind, size = divmod(number(data,i),64)
        i += 2
        if size == 63:
            size = int.from_bytes(data[i:i+4],"little")
            i += 4
        if i+size > len(data):
            raise ValueError("越界标签")
        yield kind, data[i:i+size]
        i += size
        if kind == 0 and i == len(data):
            return
    raise ValueError("时间轴不完整")


def timeline(defs, symbol, parents=()):
    kind, body = defs[symbol]
    if parents and kind in (2,22,32,83,35,36):
        return ""
    if kind != 39 or symbol in parents:
        raise ValueError("子图有独立动画或未识别")
    mask, held = "", False
    for tag, data in tags(body,4):
        # 3481 的五帧子图在首帧后只有连续 ShowFrame 和 End。逐层拒绝后续显示指令。
        if parents and mask and tag not in (0,1):
            raise ValueError("子图有独立动画")
        if tag == 1:
            mask += "1" if held else "0"
        elif tag in (26,70):
            if data[0]&128 or (tag==70 and data[1]&24):
                raise ValueError("动态子对象")
            if data[0]&2:
                timeline(defs,number(data,3 if tag==26 else 4),parents+(symbol,))
        elif tag not in (0,28):
            raise ValueError("动态或未知标签")
        held = tag==1
    if not mask or len(mask) != number(body,2):
        raise ValueError("帧数不符")
    return mask


def inspect(path):
    data = path.read_bytes()
    if data[:3] == b"CWS":
        data = b"FWS"+data[3:8]+zlib.decompress(data[8:])
    if data[:3] != b"FWS" or len(data) != int.from_bytes(data[4:8],"little"):
        raise ValueError("无效 FWS")
    defs, names = {}, {}
    for tag, body in tags(data,12+(5+4*(data[8]>>3)+7)//8):
        if tag in (2,22,32,35,36,39,83):
            defs[number(body)] = (tag,body)
        if tag == 82 and any(s in body for s in (b"addFrameScript",b"addEventListener",b"gotoAnd",b"enterFrame")):
            raise ValueError("需要重新审查脚本")
        if tag == 76:
            i = 2
            for _ in range(number(body)):
                j = body.index(0,i+2)
                names[body[i+2:j].decode()] = number(body,i)
                i = j+1
    return data, defs, names


def verify(root):
    text = (root/"analysis/AS3Project/src/com/game/engine/utils/StillFrames.as").read_text(encoding="utf8")
    for asset in ASSETS:
        url = "assets/man/"+asset+".swf"
        data, defs, names = inspect(root/"造梦西游4"/url)
        block = text.split('case "'+url+'":')[1].split("} : null;")[0]
        masks = re.findall(r'"(\w+)":"([01]+)"',block)
        digest = hashlib.sha256(data).hexdigest()
        if not masks or f'matches(item,{len(data)},"{digest}")' not in block:
            raise ValueError("失效或无动作 " + url)
        for name, mask in masks:
            if mask != timeline(defs,names[name]) or mask[0] != "0":
                raise ValueError("静帧表不匹配 " + url + " " + name)
        print(asset,len(masks),sum(len(v) for _,v in masks),sum(v.count("1") for _,v in masks),digest)


if __name__=="__main__":
    verify(Path(__file__).resolve().parents[3])
