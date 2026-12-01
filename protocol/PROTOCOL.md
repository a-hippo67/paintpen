# PaintPen 通信协议 v1

传输：TCP 长连接。PC = 服务端（默认 8765），平板 = 客户端。所有多字节整数字段均为 **大端（network order）**。

## 包头（12 字节）

| 偏移 | 长度 | 字段 | 说明 |
|---|---|---|---|
| 0 | 4 | magic | `PPEN` |
| 4 | 1 | type | 消息类型 |
| 5 | 1 | flags | 保留，0 |
| 6 | 2 | reserved | 0 |
| 8 | 4 | len | payload 长度（大端） |

## 消息类型

| type | 方向 | payload |
|---|---|---|
| 0x01 FRAME_FULL | PC→平板 | SnapHeader(16B) + JPEG |
| 0x02 FRAME_ROI | PC→平板 | RoiHeader(28B) + JPEG |
| 0x10 PEN | 平板→PC | EventMsg(12B)，左键（带信号看门狗） |
| 0x11 TOUCH | 平板→PC | EventMsg(12B)，左键 |
| 0x12 VIEWPORT | 平板→PC | ViewportMsg(16B)，请求只发该区域 |
| 0x20 CONFIG | 平板→PC | ConfigMsg(10B) |
| 0x30 PING / 0x31 PONG | 双向 | 空 |

### SnapHeader (20B)
`screenW:int32, screenH:int32, imgW:int32, imgH:int32, seq:uint32`

### RoiHeader (28B)
`rx:int32, ry:int32, rw:int32, rh:int32, imgW:int32, imgH:int32, seq:uint32`

### EventMsg (10B)
`x:int16, y:int16, action:uint8, button:uint8, pressure:uint16, pad:uint16`

- action: 0=DOWN, 1=MOVE, 2=UP
- x/y：**PC 虚拟屏幕物理像素坐标**（不是平板坐标）
- button: PEN=2(手写笔), TOUCH=1(触摸)。PC 端两者都注入左键；PEN 有 300ms 信号看门狗（无后续笔事件自动释放按键），TOUCH 无。

### ViewportMsg (16B)
`x:int32, y:int32, w:int32, h:int32` —— 期望的 PC 屏幕区域，PC 只回该区域 JPEG。

### ConfigMsg (8B)
`roiEnabled:uint8, quality:uint8, fps:uint8, stylusMode:uint8, scalePercent:uint16, pad:uint16`

## 坐标映射（最容易错的地方）

平板视图上绘制的矩形是 `imgRect`（View 坐标），它对应的 PC 屏幕矩形是 `srcRect`（物理像素）。

```
pcX = srcRect.x + (viewX - imgRect.left) * srcRect.w / imgRect.width
pcY = srcRect.y + (viewY - imgRect.top)  * srcRect.h / imgRect.height
```

- `viewX/viewY` 必须取 `MotionEvent.getX()/getY()`（View 坐标系）。
- **不要用 `getRawX()/getRawY()`**：平板画面已经被系统缩放/状态栏偏移，raw 坐标会把映射整体错位。
- FRAME_FULL 时 `srcRect=(0,0,screenW,screenH)`；FRAME_ROI 时 `srcRect=(rx,ry,rw,rh)`，必须按帧头更新，不能沿用上一帧。

## 手写笔 / 触摸仲裁

- 手写笔模式开启：笔 DOWN 时忽略一切非笔 pointer（棕榈防误触），直到笔 UP。笔映射左键（DOWN/MOVE/UP）；笔信号中断 300ms 后 PC 自动释放按键。
- 手写笔模式关闭：≥2 指 = 平移缩放（只改视图，不动 PC 鼠标）；单指点击 = 左键点击；单指移动超过阈值 = 左键按下拖动。
- 无论哪种模式，VIEWPORT 变化只影响传输区域，不改变事件坐标的映射公式。

## 发现

- mDNS：`_paintpen._tcp.local.`，UDP 5353，PTR/SRV/TXT/A，TXT 带 `ver=1`、`roi=1`。
- 兜底：PC 每 2 秒向 UDP 8766 广播 `PAINTPEN1:<port>`，平板可直接监听拿到地址。
