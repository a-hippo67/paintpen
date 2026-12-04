.class public Lcom/gcx/paintpen/CanvasView;
.super Landroid/view/View;
.source "CanvasView.java"

# interfaces
.implements Lcom/gcx/paintpen/NetClient$Listener;


# static fields
.field private static final PEN_JITTER_MS:J = 0x2dL


# instance fields
.field private baseScale:F

.field private bitmap:Landroid/graphics/Bitmap;

.field private cfg:Lcom/gcx/paintpen/Config;

.field private final imgRect:Landroid/graphics/RectF;

.field private lastSeq:J

.field private lastViewport:J

.field private lastX:F

.field private lastY:F

.field private net:Lcom/gcx/paintpen/NetClient;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private penDown:Z

.field private penDownAt:J

.field private penDownX:I

.field private penDownY:I

.field private final penFlush:Ljava/lang/Runnable;

.field private penId:I

.field private penPending:Z

.field private final penTrail:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[I>;"
        }
    .end annotation
.end field

.field private pinchAX:F

.field private pinchAY:F

.field private pinchDist:F

.field private pinchScale:F

.field private pinching:Z

.field private screenH:I

.field private screenW:I

.field private srcH:I

.field private srcW:I

.field private srcX:I

.field private srcY:I

.field private touchDragging:Z

.field private userScale:F


# direct methods
.method static bridge synthetic -$$Nest$fgetpenDownX(Lcom/gcx/paintpen/CanvasView;)I
    .locals 0

    iget p0, p0, Lcom/gcx/paintpen/CanvasView;->penDownX:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpenDownY(Lcom/gcx/paintpen/CanvasView;)I
    .locals 0

    iget p0, p0, Lcom/gcx/paintpen/CanvasView;->penDownY:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpenPending(Lcom/gcx/paintpen/CanvasView;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/gcx/paintpen/CanvasView;->penPending:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputpenPending(Lcom/gcx/paintpen/CanvasView;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/gcx/paintpen/CanvasView;->penPending:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$msendPenAt(Lcom/gcx/paintpen/CanvasView;III)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/gcx/paintpen/CanvasView;->sendPenAt(III)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 5

    .line 45
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 18
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gcx/paintpen/CanvasView;->paint:Landroid/graphics/Paint;

    .line 19
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    .line 21
    const/4 p1, 0x0

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->srcX:I

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->srcY:I

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->srcW:I

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->srcH:I

    .line 22
    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    .line 23
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    const/4 v1, 0x0

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 27
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/gcx/paintpen/CanvasView;->lastSeq:J

    .line 29
    iput-boolean p1, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    .line 30
    const/4 v2, -0x1

    iput v2, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    .line 35
    iput-boolean p1, p0, Lcom/gcx/paintpen/CanvasView;->penPending:Z

    .line 36
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/gcx/paintpen/CanvasView;->penDownAt:J

    .line 37
    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->penDownX:I

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->penDownY:I

    .line 38
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/gcx/paintpen/CanvasView;->penTrail:Ljava/util/ArrayList;

    .line 39
    iput-boolean p1, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    .line 40
    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->lastX:F

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->lastY:F

    .line 41
    iput-boolean p1, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    .line 42
    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->pinchDist:F

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->pinchScale:F

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->pinchAX:F

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->pinchAY:F

    .line 43
    iput-wide v2, p0, Lcom/gcx/paintpen/CanvasView;->lastViewport:J

    .line 208
    new-instance p1, Lcom/gcx/paintpen/CanvasView$1;

    invoke-direct {p1, p0}, Lcom/gcx/paintpen/CanvasView$1;-><init>(Lcom/gcx/paintpen/CanvasView;)V

    iput-object p1, p0, Lcom/gcx/paintpen/CanvasView;->penFlush:Ljava/lang/Runnable;

    .line 45
    return-void
.end method

.method private static clampInt(FII)I
    .locals 0

    .line 181
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 182
    if-lt p0, p1, :cond_0

    move p1, p0

    .line 183
    :cond_0
    if-gt p1, p2, :cond_1

    move p2, p1

    .line 184
    :cond_1
    return p2
.end method

.method private clampPan()V
    .locals 8

    .line 134
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    mul-float v0, v0, v1

    .line 135
    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->srcW:I

    int-to-float v1, v1

    mul-float v1, v1, v0

    iget v2, p0, Lcom/gcx/paintpen/CanvasView;->srcH:I

    int-to-float v2, v2

    mul-float v2, v2, v0

    .line 136
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->originX()F

    move-result v3

    iget v4, p0, Lcom/gcx/paintpen/CanvasView;->srcX:I

    int-to-float v4, v4

    mul-float v4, v4, v0

    add-float/2addr v3, v4

    iget v4, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    add-float/2addr v3, v4

    .line 137
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->originY()F

    move-result v4

    iget v5, p0, Lcom/gcx/paintpen/CanvasView;->srcY:I

    int-to-float v5, v5

    mul-float v5, v5, v0

    add-float/2addr v4, v5

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    add-float/2addr v4, v0

    .line 138
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    .line 139
    const/4 v6, 0x0

    cmpl-float v7, v0, v6

    if-lez v7, :cond_3

    .line 140
    cmpl-float v7, v1, v0

    if-ltz v7, :cond_1

    .line 141
    cmpl-float v7, v3, v6

    if-lez v7, :cond_0

    iget v7, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    sub-float/2addr v7, v3

    iput v7, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    .line 142
    :cond_0
    add-float/2addr v3, v1

    cmpg-float v1, v3, v0

    if-gez v1, :cond_3

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    sub-float/2addr v0, v3

    add-float/2addr v1, v0

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    goto :goto_0

    .line 144
    :cond_1
    cmpg-float v7, v3, v6

    if-gez v7, :cond_2

    iget v7, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    sub-float/2addr v7, v3

    iput v7, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    .line 145
    :cond_2
    add-float/2addr v3, v1

    cmpl-float v1, v3, v0

    if-lez v1, :cond_3

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    sub-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    .line 148
    :cond_3
    :goto_0
    cmpl-float v0, v5, v6

    if-lez v0, :cond_7

    .line 149
    cmpl-float v0, v2, v5

    if-ltz v0, :cond_5

    .line 150
    cmpl-float v0, v4, v6

    if-lez v0, :cond_4

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    sub-float/2addr v0, v4

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 151
    :cond_4
    add-float/2addr v4, v2

    cmpg-float v0, v4, v5

    if-gez v0, :cond_7

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    sub-float/2addr v5, v4

    add-float/2addr v0, v5

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    goto :goto_1

    .line 153
    :cond_5
    cmpg-float v0, v4, v6

    if-gez v0, :cond_6

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    sub-float/2addr v0, v4

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 154
    :cond_6
    add-float/2addr v4, v2

    cmpl-float v0, v4, v5

    if-lez v0, :cond_7

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    sub-float/2addr v4, v5

    sub-float/2addr v0, v4

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 157
    :cond_7
    :goto_1
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->syncRect()V

    .line 158
    return-void
.end method

.method private static distance(Landroid/view/MotionEvent;II)F
    .locals 2

    .line 395
    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p0, p2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-virtual {p0, p2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p0

    sub-float/2addr p1, p0

    .line 396
    mul-float v0, v0, v0

    mul-float p1, p1, p1

    add-float/2addr v0, p1

    float-to-double p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method private flushPenTrail()V
    .locals 2

    .line 217
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->penTrail:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 218
    :cond_0
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    invoke-virtual {v0}, Lcom/gcx/paintpen/NetClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    iget-object v1, p0, Lcom/gcx/paintpen/CanvasView;->penTrail:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/gcx/paintpen/NetClient;->sendPenBatch(Ljava/util/ArrayList;)V

    .line 219
    :cond_1
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->penTrail:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 220
    return-void
.end method

.method private mapX(F)F
    .locals 2

    .line 171
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->syncRect()V

    .line 172
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    return v1

    .line 173
    :cond_0
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->srcX:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, v1

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->srcW:I

    int-to-float v1, v1

    mul-float p1, p1, v1

    iget-object v1, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method private mapY(F)F
    .locals 2

    .line 176
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->syncRect()V

    .line 177
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    return v1

    .line 178
    :cond_0
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->srcY:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, v1

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->srcH:I

    int-to-float v1, v1

    mul-float p1, p1, v1

    iget-object v1, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method private originX()F
    .locals 3

    .line 121
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    int-to-float v1, v1

    iget v2, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    return v0
.end method

.method private originY()F
    .locals 3

    .line 122
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    int-to-float v1, v1

    iget v2, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    return v0
.end method

.method private recalcBase()V
    .locals 4

    .line 115
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->srcW:I

    :goto_0
    int-to-float v0, v0

    .line 116
    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    if-lez v1, :cond_1

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->srcH:I

    :goto_1
    int-to-float v1, v1

    .line 117
    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_2

    cmpg-float v2, v1, v2

    if-lez v2, :cond_2

    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->getWidth()I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->getHeight()I

    move-result v2

    if-lez v2, :cond_2

    .line 118
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v0

    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    .line 119
    return-void

    .line 117
    :cond_2
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    return-void
.end method

.method private requestViewport()V
    .locals 7

    .line 223
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    iget-boolean v0, v0, Lcom/gcx/paintpen/Config;->roiMode:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    invoke-virtual {v0}, Lcom/gcx/paintpen/NetClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 224
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 225
    iget-wide v2, p0, Lcom/gcx/paintpen/CanvasView;->lastViewport:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    return-void

    .line 226
    :cond_0
    iput-wide v0, p0, Lcom/gcx/paintpen/CanvasView;->lastViewport:J

    .line 227
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/gcx/paintpen/CanvasView;->mapX(F)F

    move-result v1

    iget v2, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v3, v2}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v1

    .line 228
    invoke-direct {p0, v0}, Lcom/gcx/paintpen/CanvasView;->mapY(F)F

    move-result v0

    iget v2, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    add-int/lit8 v2, v2, -0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, v3, v2}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v0

    .line 229
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v2}, Lcom/gcx/paintpen/CanvasView;->mapX(F)F

    move-result v2

    add-int/lit8 v3, v1, 0x40

    iget v4, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {v2, v3, v4}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v2

    .line 230
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0, v3}, Lcom/gcx/paintpen/CanvasView;->mapY(F)F

    move-result v3

    add-int/lit8 v4, v0, 0x40

    iget v5, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v3, v4, v5}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v3

    .line 231
    iget-object v4, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    sub-int/2addr v2, v1

    sub-int/2addr v3, v0

    invoke-virtual {v4, v1, v0, v2, v3}, Lcom/gcx/paintpen/NetClient;->sendViewport(IIII)V

    .line 232
    return-void

    .line 223
    :cond_1
    return-void
.end method

.method private sendEvent(Landroid/view/MotionEvent;III)V
    .locals 9

    .line 188
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    invoke-virtual {v0}, Lcom/gcx/paintpen/NetClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 189
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/gcx/paintpen/CanvasView;->mapX(F)F

    move-result v0

    const/4 v1, 0x0

    const v2, 0xffff

    invoke-static {v0, v1, v2}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v5

    .line 190
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/gcx/paintpen/CanvasView;->mapY(F)F

    move-result p1

    invoke-static {p1, v1, v2}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v6

    .line 191
    iget-object v3, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    const/16 p1, 0x10

    if-ne p3, p1, :cond_0

    const/4 p1, 0x2

    const/4 v8, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    const/4 v8, 0x1

    :goto_0
    move v4, p3

    move v7, p4

    invoke-virtual/range {v3 .. v8}, Lcom/gcx/paintpen/NetClient;->sendEvent(IIIII)V

    .line 192
    return-void

    .line 188
    :cond_1
    return-void
.end method

.method private sendPenAt(III)V
    .locals 7

    .line 204
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    invoke-virtual {v0}, Lcom/gcx/paintpen/NetClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 205
    iget-object v1, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    const/16 v2, 0x10

    const/4 v6, 0x2

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v1 .. v6}, Lcom/gcx/paintpen/NetClient;->sendEvent(IIIII)V

    .line 206
    return-void

    .line 204
    :cond_0
    return-void
.end method

.method private syncRect()V
    .locals 6

    .line 126
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    mul-float v0, v0, v1

    .line 127
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->originX()F

    move-result v1

    iget v2, p0, Lcom/gcx/paintpen/CanvasView;->srcX:I

    int-to-float v2, v2

    mul-float v2, v2, v0

    add-float/2addr v1, v2

    iget v2, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    add-float/2addr v1, v2

    .line 128
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->originY()F

    move-result v2

    iget v3, p0, Lcom/gcx/paintpen/CanvasView;->srcY:I

    int-to-float v3, v3

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    iget v3, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    add-float/2addr v2, v3

    .line 129
    iget-object v3, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    iget v4, p0, Lcom/gcx/paintpen/CanvasView;->srcW:I

    int-to-float v4, v4

    mul-float v4, v4, v0

    add-float/2addr v4, v1

    iget v5, p0, Lcom/gcx/paintpen/CanvasView;->srcH:I

    int-to-float v5, v5

    mul-float v5, v5, v0

    add-float/2addr v5, v2

    invoke-virtual {v3, v1, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 130
    return-void
.end method

.method private trailEvent(Landroid/view/MotionEvent;II)V
    .locals 3

    .line 196
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    invoke-virtual {v0}, Lcom/gcx/paintpen/NetClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 197
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/gcx/paintpen/CanvasView;->mapX(F)F

    move-result v0

    const/4 v1, 0x0

    const v2, 0xffff

    invoke-static {v0, v1, v2}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v0

    .line 198
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/gcx/paintpen/CanvasView;->mapY(F)F

    move-result p1

    invoke-static {p1, v1, v2}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result p1

    .line 199
    iget-object p2, p0, Lcom/gcx/paintpen/CanvasView;->penTrail:Ljava/util/ArrayList;

    const/4 v1, 0x2

    filled-new-array {v0, p1, p3, v1}, [I

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 200
    return-void

    .line 196
    :cond_0
    return-void
.end method


# virtual methods
.method public attach(Lcom/gcx/paintpen/NetClient;Lcom/gcx/paintpen/Config;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    iput-object p2, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    return-void
.end method

.method public detach()V
    .locals 2

    .line 51
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    iput-object v0, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    .line 52
    iput-object v0, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    .line 53
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->penTrail:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 54
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gcx/paintpen/CanvasView;->penPending:Z

    .line 55
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->penFlush:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/gcx/paintpen/CanvasView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 56
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/gcx/paintpen/CanvasView;->lastSeq:J

    .line 57
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->resetTransform()V

    .line 58
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 162
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 163
    const/16 v0, 0x14

    const/16 v1, 0x1a

    const/16 v2, 0x12

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 164
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 165
    :cond_0
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->syncRect()V

    .line 166
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/gcx/paintpen/CanvasView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 167
    return-void
.end method

.method public onFrame(IIIIIIII[B)V
    .locals 5

    .line 70
    array-length v0, p9

    const/4 v1, 0x0

    invoke-static {p9, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p9

    .line 71
    if-nez p9, :cond_0

    return-void

    .line 73
    :cond_0
    const/4 v0, 0x3

    const/4 v2, 0x0

    if-ne p1, v0, :cond_3

    .line 75
    iget-object p1, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    if-ne p1, p6, :cond_2

    iget-object p1, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    if-ne p1, p7, :cond_2

    .line 76
    int-to-long p4, p8

    iget-wide p6, p0, Lcom/gcx/paintpen/CanvasView;->lastSeq:J

    cmp-long p1, p4, p6

    if-gtz p1, :cond_1

    return-void

    .line 77
    :cond_1
    iput-wide p4, p0, Lcom/gcx/paintpen/CanvasView;->lastSeq:J

    .line 78
    new-instance p1, Landroid/graphics/Canvas;

    iget-object p4, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    invoke-direct {p1, p4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 79
    int-to-float p2, p2

    int-to-float p3, p3

    invoke-virtual {p1, p9, p2, p3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 80
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->postInvalidate()V

    .line 81
    return-void

    .line 75
    :cond_2
    return-void

    .line 84
    :cond_3
    int-to-long p6, p8

    iget-wide v3, p0, Lcom/gcx/paintpen/CanvasView;->lastSeq:J

    cmp-long p8, p6, v3

    if-gez p8, :cond_4

    return-void

    .line 85
    :cond_4
    iput-wide p6, p0, Lcom/gcx/paintpen/CanvasView;->lastSeq:J

    .line 86
    iget-object p6, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    if-eqz p6, :cond_6

    iget-object p6, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p6

    invoke-virtual {p9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p7

    if-ne p6, p7, :cond_5

    iget-object p6, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    .line 87
    invoke-virtual {p6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p6

    invoke-virtual {p9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p7

    if-eq p6, p7, :cond_6

    .line 88
    :cond_5
    iget-object p6, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p6}, Landroid/graphics/Bitmap;->recycle()V

    .line 89
    iput-object v2, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    .line 91
    :cond_6
    iget-object p6, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    const/4 p7, 0x1

    if-nez p6, :cond_7

    .line 92
    sget-object p6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-virtual {p9, p6, p7}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p6

    iput-object p6, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 94
    :cond_7
    new-instance p6, Landroid/graphics/Canvas;

    iget-object p8, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    invoke-direct {p6, p8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 95
    const/4 p8, 0x0

    invoke-virtual {p6, p9, p8, p8, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 97
    :goto_0
    if-ne p1, p7, :cond_8

    .line 98
    iput p4, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    iput p5, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    .line 99
    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->srcX:I

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->srcY:I

    iput p4, p0, Lcom/gcx/paintpen/CanvasView;->srcW:I

    iput p5, p0, Lcom/gcx/paintpen/CanvasView;->srcH:I

    goto :goto_1

    .line 101
    :cond_8
    iput p2, p0, Lcom/gcx/paintpen/CanvasView;->srcX:I

    iput p3, p0, Lcom/gcx/paintpen/CanvasView;->srcY:I

    iput p4, p0, Lcom/gcx/paintpen/CanvasView;->srcW:I

    iput p5, p0, Lcom/gcx/paintpen/CanvasView;->srcH:I

    .line 102
    iget p1, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    if-gtz p1, :cond_9

    add-int/2addr p2, p4

    iput p2, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    add-int/2addr p3, p5

    iput p3, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    .line 104
    :cond_9
    :goto_1
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->recalcBase()V

    .line 105
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->postInvalidate()V

    .line 106
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 110
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 111
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->recalcBase()V

    .line 112
    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .locals 0

    .line 66
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 13

    .line 237
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 238
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    .line 239
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    .line 240
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v3

    .line 241
    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x2

    if-eq v3, v6, :cond_0

    const/4 v7, 0x4

    if-eq v3, v7, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    .line 243
    :goto_0
    nop

    .line 244
    iget-object v7, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    const/4 v8, -0x1

    const/4 v9, 0x6

    if-eqz v7, :cond_f

    iget-object v7, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    iget-boolean v7, v7, Lcom/gcx/paintpen/Config;->stylusMode:Z

    if-eqz v7, :cond_f

    .line 245
    iget-boolean v7, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    const v10, 0xffff

    if-eqz v7, :cond_c

    .line 246
    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    .line 247
    const-wide/16 v2, 0x2d

    if-gez v1, :cond_4

    .line 248
    if-eq v0, v4, :cond_1

    if-eq v0, v9, :cond_1

    goto :goto_2

    .line 249
    :cond_1
    iget-object p1, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    iget-boolean p1, p1, Lcom/gcx/paintpen/Config;->batchPen:Z

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->flushPenTrail()V

    goto :goto_1

    .line 250
    :cond_2
    iget-boolean p1, p0, Lcom/gcx/paintpen/CanvasView;->penPending:Z

    if-eqz p1, :cond_3

    .line 251
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->penPending:Z

    .line 252
    iget-object p1, p0, Lcom/gcx/paintpen/CanvasView;->penFlush:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/gcx/paintpen/CanvasView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 253
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v9, p0, Lcom/gcx/paintpen/CanvasView;->penDownAt:J

    sub-long/2addr v0, v9

    cmp-long p1, v0, v2

    if-ltz p1, :cond_3

    .line 254
    iget p1, p0, Lcom/gcx/paintpen/CanvasView;->penDownX:I

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->penDownY:I

    invoke-direct {p0, p1, v0, v5}, Lcom/gcx/paintpen/CanvasView;->sendPenAt(III)V

    .line 255
    iget p1, p0, Lcom/gcx/paintpen/CanvasView;->penDownX:I

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->penDownY:I

    invoke-direct {p0, p1, v0, v6}, Lcom/gcx/paintpen/CanvasView;->sendPenAt(III)V

    .line 258
    :cond_3
    :goto_1
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    iput v8, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    .line 260
    :goto_2
    return v4

    .line 262
    :cond_4
    const/16 v7, 0x10

    if-ne v0, v6, :cond_7

    .line 263
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    iget-boolean v0, v0, Lcom/gcx/paintpen/Config;->batchPen:Z

    if-eqz v0, :cond_5

    .line 264
    invoke-direct {p0, p1, v1, v4}, Lcom/gcx/paintpen/CanvasView;->trailEvent(Landroid/view/MotionEvent;II)V

    goto :goto_4

    .line 266
    :cond_5
    iget-boolean v0, p0, Lcom/gcx/paintpen/CanvasView;->penPending:Z

    if-eqz v0, :cond_6

    .line 267
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->penPending:Z

    .line 268
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->penFlush:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/gcx/paintpen/CanvasView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 269
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/gcx/paintpen/CanvasView;->mapX(F)F

    move-result v0

    invoke-static {v0, v5, v10}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v0

    .line 270
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-direct {p0, v2}, Lcom/gcx/paintpen/CanvasView;->mapY(F)F

    move-result v2

    invoke-static {v2, v5, v10}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v2

    .line 269
    invoke-direct {p0, v0, v2, v5}, Lcom/gcx/paintpen/CanvasView;->sendPenAt(III)V

    .line 273
    :cond_6
    invoke-direct {p0, p1, v1, v7, v4}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    goto :goto_4

    .line 275
    :cond_7
    if-eq v0, v4, :cond_8

    if-eq v0, v9, :cond_8

    goto :goto_4

    .line 276
    :cond_8
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    iget-boolean v0, v0, Lcom/gcx/paintpen/Config;->batchPen:Z

    if-eqz v0, :cond_9

    .line 277
    invoke-direct {p0, p1, v1, v6}, Lcom/gcx/paintpen/CanvasView;->trailEvent(Landroid/view/MotionEvent;II)V

    .line 278
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->flushPenTrail()V

    goto :goto_3

    .line 279
    :cond_9
    iget-boolean v0, p0, Lcom/gcx/paintpen/CanvasView;->penPending:Z

    if-eqz v0, :cond_a

    .line 280
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->penPending:Z

    .line 281
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->penFlush:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/gcx/paintpen/CanvasView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 282
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iget-wide v11, p0, Lcom/gcx/paintpen/CanvasView;->penDownAt:J

    sub-long/2addr v9, v11

    cmp-long v0, v9, v2

    if-ltz v0, :cond_b

    .line 283
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->penDownX:I

    iget v2, p0, Lcom/gcx/paintpen/CanvasView;->penDownY:I

    invoke-direct {p0, v0, v2, v5}, Lcom/gcx/paintpen/CanvasView;->sendPenAt(III)V

    .line 284
    invoke-direct {p0, p1, v1, v7, v6}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    goto :goto_3

    .line 288
    :cond_a
    invoke-direct {p0, p1, v1, v7, v6}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    .line 290
    :cond_b
    :goto_3
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    iput v8, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    .line 292
    :goto_4
    return v4

    .line 294
    :cond_c
    if-nez v0, :cond_e

    if-eqz v3, :cond_e

    .line 295
    iput v2, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    .line 296
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    iget-boolean v0, v0, Lcom/gcx/paintpen/Config;->batchPen:Z

    if-eqz v0, :cond_d

    .line 297
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->penTrail:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 298
    invoke-direct {p0, p1, v1, v5}, Lcom/gcx/paintpen/CanvasView;->trailEvent(Landroid/view/MotionEvent;II)V

    goto :goto_5

    .line 300
    :cond_d
    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->penPending:Z

    .line 301
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/gcx/paintpen/CanvasView;->penDownAt:J

    .line 302
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/gcx/paintpen/CanvasView;->mapX(F)F

    move-result v0

    invoke-static {v0, v5, v10}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->penDownX:I

    .line 303
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/gcx/paintpen/CanvasView;->mapY(F)F

    move-result p1

    invoke-static {p1, v5, v10}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result p1

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->penDownY:I

    .line 304
    iget-object p1, p0, Lcom/gcx/paintpen/CanvasView;->penFlush:Ljava/lang/Runnable;

    const-wide/16 v0, 0x37

    invoke-virtual {p0, p1, v0, v1}, Lcom/gcx/paintpen/CanvasView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 306
    :goto_5
    return v4

    .line 309
    :cond_e
    const/4 v2, 0x0

    goto :goto_6

    .line 312
    :cond_f
    const/4 v2, 0x1

    :goto_6
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    .line 313
    const/4 v7, 0x5

    const/high16 v10, 0x40000000    # 2.0f

    if-ne v0, v7, :cond_10

    if-lt v3, v6, :cond_10

    .line 314
    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    .line 315
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v5, v4}, Lcom/gcx/paintpen/CanvasView;->distance(Landroid/view/MotionEvent;II)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->pinchDist:F

    .line 316
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->pinchScale:F

    .line 318
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    add-float/2addr v0, v1

    div-float/2addr v0, v10

    .line 319
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v1, p1

    div-float/2addr v1, v10

    .line 320
    invoke-direct {p0, v0}, Lcom/gcx/paintpen/CanvasView;->mapX(F)F

    move-result p1

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->pinchAX:F

    .line 321
    invoke-direct {p0, v1}, Lcom/gcx/paintpen/CanvasView;->mapY(F)F

    move-result p1

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->pinchAY:F

    .line 322
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    .line 323
    return v4

    .line 325
    :cond_10
    if-ne v0, v9, :cond_13

    .line 326
    iget-boolean v7, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    if-eqz v7, :cond_13

    .line 327
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    .line 330
    if-nez v1, :cond_11

    const/4 v5, 0x1

    .line 331
    :cond_11
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ge v5, v0, :cond_12

    .line 332
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->lastX:F

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->lastY:F

    .line 334
    :cond_12
    return v4

    .line 337
    :cond_13
    iget-boolean v7, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    if-eqz v7, :cond_16

    if-ne v0, v6, :cond_16

    if-lt v3, v6, :cond_16

    .line 338
    invoke-static {p1, v5, v4}, Lcom/gcx/paintpen/CanvasView;->distance(Landroid/view/MotionEvent;II)F

    move-result v0

    .line 339
    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->pinchScale:F

    mul-float v1, v1, v0

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->pinchDist:F

    div-float/2addr v1, v0

    .line 340
    const/high16 v0, 0x3e800000    # 0.25f

    cmpg-float v2, v1, v0

    if-gez v2, :cond_14

    const/high16 v1, 0x3e800000    # 0.25f

    .line 341
    :cond_14
    const/high16 v0, 0x40c00000    # 6.0f

    cmpl-float v2, v1, v0

    if-lez v2, :cond_15

    const/high16 v1, 0x40c00000    # 6.0f

    .line 342
    :cond_15
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    add-float/2addr v0, v2

    div-float/2addr v0, v10

    .line 343
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v2, p1

    div-float/2addr v2, v10

    .line 344
    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    .line 345
    iget p1, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    mul-float p1, p1, v1

    .line 346
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->originX()F

    move-result v1

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->pinchAX:F

    mul-float v1, v1, p1

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    .line 347
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->originY()F

    move-result v0

    sub-float/2addr v2, v0

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->pinchAY:F

    mul-float v0, v0, p1

    sub-float/2addr v2, v0

    iput v2, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 348
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->clampPan()V

    .line 349
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->requestViewport()V

    .line 350
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->invalidate()V

    .line 351
    return v4

    .line 353
    :cond_16
    if-nez v0, :cond_17

    .line 354
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->lastX:F

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->lastY:F

    .line 355
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    .line 356
    return v4

    .line 358
    :cond_17
    const/16 v3, 0x11

    if-ne v0, v6, :cond_1b

    iget-boolean v7, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    if-nez v7, :cond_1b

    .line 359
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iget v6, p0, Lcom/gcx/paintpen/CanvasView;->lastX:F

    sub-float/2addr v0, v6

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    iget v7, p0, Lcom/gcx/paintpen/CanvasView;->lastY:F

    sub-float/2addr v6, v7

    .line 360
    iget-boolean v7, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    if-nez v7, :cond_18

    mul-float v7, v0, v0

    mul-float v8, v6, v6

    add-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    const-wide/high16 v9, 0x4020000000000000L    # 8.0

    cmpl-double v11, v7, v9

    if-lez v11, :cond_18

    .line 361
    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    .line 362
    if-eqz v2, :cond_18

    invoke-direct {p0, p1, v1, v3, v5}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    .line 364
    :cond_18
    iget-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    if-eqz v5, :cond_1a

    .line 365
    iget v5, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    add-float/2addr v5, v0

    iput v5, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    add-float/2addr v0, v6

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 366
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->clampPan()V

    .line 367
    if-eqz v2, :cond_19

    invoke-direct {p0, p1, v1, v3, v4}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    .line 368
    :cond_19
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->requestViewport()V

    .line 370
    :cond_1a
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->lastX:F

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->lastY:F

    .line 371
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->invalidate()V

    .line 372
    return v4

    .line 374
    :cond_1b
    if-ne v0, v4, :cond_1e

    .line 375
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    .line 376
    if-eqz v2, :cond_1d

    .line 377
    iget-boolean v0, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    if-eqz v0, :cond_1c

    .line 378
    invoke-direct {p0, p1, v1, v3, v6}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    goto :goto_7

    .line 380
    :cond_1c
    invoke-direct {p0, p1, v1, v3, v5}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    .line 381
    invoke-direct {p0, p1, v1, v3, v6}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    .line 384
    :cond_1d
    :goto_7
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    .line 385
    return v4

    .line 387
    :cond_1e
    const/4 p1, 0x3

    if-ne v0, p1, :cond_1f

    .line 388
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    .line 389
    iget-boolean p1, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    if-eqz p1, :cond_1f

    iget-object p1, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    if-eqz p1, :cond_1f

    iget-object p1, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    iget-boolean p1, p1, Lcom/gcx/paintpen/Config;->batchPen:Z

    if-eqz p1, :cond_1f

    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->flushPenTrail()V

    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    iput v8, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    .line 391
    :cond_1f
    return v4
.end method

.method public resetTransform()V
    .locals 2

    .line 61
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 62
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    iput-boolean v1, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    iput-boolean v1, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    .line 63
    iget-object v1, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 64
    return-void
.end method
