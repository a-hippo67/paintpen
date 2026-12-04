# PaintPen 通信协议 v2

传输：TCP 长连接。PC = 服务端，平板 = 客户端。所有多字节整数字段均为 **大端（network order）**。

v2 起一条「会话」由 **1 条主接口 + N 条扩展接口** 组成：

- **主接口**（端口 P，默认 8765）：只跑控制面 —— 平板→PC 的 CONFIG / PEN / TOUCH / PEN_BATCH / VIEWPORT / PING。**不传画面**。mDNS 广播的就是这个端口。
- **扩展接口**（端口 P+1 … P+N）：只跑数据面 —— PC→平板 的 FRAME_FULL / FRAME_ROI / FRAME_DIFF。每条独立线程抓帧，帧率 = 总帧率 / N，启动时按 `i * (1000 / (N*fps))` 错相，保证画面均匀到达。

所有扩展接口共用 PC 端全局设置（由主接口的 CONFIG 更新），不各自接收 CONFIG。

## 包头（12 字节）

| 偏移 | 长度 | 字段 | 说明 |
|---|---|---|---|
| 0 | 4 | magic | `PPEN` |
| 4 | 1 | type | 消息类型 |
| 5 | 1 | flags | 保留，0 |
| 6 | 2 | reserved | 0 |
| 8 | 4 | len | payload 长度（大端） |

## 消息类型

| type | 方向 | 连接 | payload |
|---|---|---|---|
| 0x01 FRAME_FULL | PC→平板 | 扩展 | SnapHeader(20B) + JPEG |
| 0x02 FRAME_ROI | PC→平板 | 扩展 | RoiHeader(28B) + JPEG；rx/ry/rw/rh = **屏幕坐标**，改变 srcRect |
| 0x03 FRAME_DIFF | PC→平板 | 扩展 | RoiHeader(28B) + JPEG；rx/ry/rw/rh = **图像像素坐标**，增量贴到已有 bitmap，**不改 srcRect** |
| 0x10 PEN | 平板→PC | 主 | EventMsg(10B)，左键（带信号看门狗） |
| 0x11 TOUCH | 平板→PC | 主 | EventMsg(10B)，左键 |
| 0x12 VIEWPORT | 平板→PC | 主 | ViewportMsg(16B)，请求只发该屏幕区域 |
| 0x13 PEN_BATCH | 平板→PC | 主 | `count:uint16` + N × EventMsg(10B)，抬笔后一次性发轨迹 |
| 0x20 CONFIG | 平板→PC | 主 | ConfigMsg(8B) |
| 0x21 INJECT_LOG | 双向 | 主 | 平板→PC：payload[0]=1 清空 / 0 查询；PC→平板：`count:uint16` + N × InjectEntry(12B) |
| 0x30 PING / 0x31 PONG | 双向 | 主 | 空 |

### SnapHeader (20B)
`screenW:int32, screenH:int32, imgW:int32, imgH:int32, seq:uint32`

### RoiHeader (28B)
`rx:int32, ry:int32, rw:int32, rh:int32, imgW:int32, imgH:int32, seq:uint32`

- FRAME_ROI：rx/ry/rw/rh 是**虚拟屏幕物理像素**区域，imgW/imgH 是该 JPEG 的像素尺寸。
- FRAME_DIFF：rx/ry/rw/rh 是**已缓存全图内的像素**区域，imgW/imgH 是**整张全图**尺寸。平板端收到后把 JPEG 解码并贴到 `(rx,ry)`，srcRect 保持不变。首帧必须是 FRAME_FULL，否则客户端没有底图可贴。

**seq 是全局单调计数器**（所有扩展接口共享），平板端只绘制 seq 大于已绘制值的帧，丢弃乱序旧帧。

### EventMsg (10B)
`x:int16, y:int16, action:uint8, button:uint8, pressure:uint16, pad:uint16`

- action: 0=DOWN, 1=MOVE, 2=UP
- x/y：**PC 虚拟屏幕物理像素坐标**（不是平板坐标）
- button: PEN=2(手写笔), TOUCH=1(触摸)。PC 端两者都注入左键；PEN 有 300ms 信号看门狗（无后续笔事件自动释放按键），TOUCH 无。

### InjectEntry (12B)
`t:uint32, x:int16, y:int16, action:uint8, button:uint8, injected:uint8, pad:uint8`

`injected` = 1 表示这一条真的驱动了电脑鼠标，0 表示被门控/抖动过滤/微动过滤拦下。用于诊断"鼠标为什么动/为什么不动"。

### ViewportMsg (16B)
`x:int32, y:int32, w:int32, h:int32` —— 期望的 PC 屏幕区域，PC 只回该区域 JPEG。

### ConfigMsg (8B)
`roiEnabled:uint8, quality:uint8, fps:uint8, stylusMode:uint8, scalePercent:uint16, flags:uint8, streamCount:uint8`

- `flags` bit0 = batchPen（抬笔后批量发轨迹），bit1 = diffMode（只传变化像素），bit2-3 = mouseMode（0=完全不控制鼠标，1=仅手写笔，2=手写笔+触摸）。
- `streamCount` = 1..10，0 或越界按 1 处理。
- 老客户端把最后两字节填 0 ⇒ 两个选项关闭、单流，完全兼容。

## 坐标映射（最容易错的地方）

平板视图上绘制的矩形是 `imgRect`（View 坐标），它对应的 PC 屏幕矩形是 `srcRect`（物理像素）。

```
pcX = srcRect.x + (viewX - imgRect.left) * srcRect.w / imgRect.width
pcY = srcRect.y + (viewY - imgRect.top)  * srcRect.h / imgRect.height
```

- `viewX/viewY` 必须取 `MotionEvent.getX()/getY()`（View 坐标系）。
- **不要用 `getRawX()/getRawY()`**：平板画面已经被系统缩放/状态栏偏移，raw 坐标会把映射整体错位。
- FRAME_FULL 时 `srcRect=(0,0,screenW,screenH)`；FRAME_ROI 时 `srcRect=(rx,ry,rw,rh)`，必须按帧头更新，不能沿用上一帧。
- FRAME_DIFF **绝不**改变 `srcRect`，只改 bitmap 内容。

## 手写笔 / 触摸仲裁

- 手写笔模式开启：笔 DOWN 时忽略一切非笔 pointer（棕榈防误触），直到笔 UP。笔映射左键；笔信号中断 300ms 后 PC 自动释放按键。
- 手写笔模式关闭：≥2 指 = 平移缩放（只改视图，不动 PC 鼠标）；单指点击 = 左键点击；单指移动超过阈值 = 左键按下拖动。
- **batchPen 开启**：笔 DOWN/MOVE/UP 全部缓存在平板本地，UP 时打成一个 PEN_BATCH 发往 PC 按序执行。代价是墨迹延迟到抬笔才出现；关闭则逐事件即时发送。

## 鼠标门控（防闪烁）

PC 端只在"有真实信号"时驱动鼠标，三道闸：

1. **抖动窗口**：笔的 DOWN 延迟 30ms 生效；这之内就抬起（笔搭在屏幕上的误触）→ 按键**一次都不按**，屏幕上不会闪。
   平板端还额外做一层 45ms 预过滤（`CanvasView.PEN_JITTER_MS`），短触连报文都不发。
2. **微动过滤**：MOVE 与上次位置相差 <1px 直接丢弃，不重绘光标。
3. **空闲解臂**：250ms 没有任何信号 → 释放按键并标记解臂，之后的零散事件不碰鼠标。

另外 UP 没有配对的 DOWN 时直接忽略；客户端断开时 `InputReset()` 释放一切。
`mouseMode` 可让 PC 完全不碰鼠标（只把平板当显示器用），由平板设置下发。
- 无论哪种模式，VIEWPORT 变化只影响传输区域，不改变事件坐标的映射公式。

## 发现

- mDNS：`_paintpen._tcp.local.`，UDP 5353，PTR/SRV/TXT/A，TXT 带 `ver=2`、`roi=1`、`streams=N`。
- 兜底：PC 每 2 秒向 UDP 8766 广播 `PAINTPEN1:<port>`，平板可直接监听拿到主接口端口；扩展端口按 `port+1 … port+N` 推导。

## 设置主权

PC 端设置窗口**只读展示**当前配置；平板进入画布后**无设置入口**。只有平板主界面能改设置，连接建立时主接口发送一次 CONFIG，PC 更新全局设置并应用到所有扩展流。运行时改设置需断开重连。
