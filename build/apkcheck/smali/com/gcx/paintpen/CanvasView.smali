.class public Lcom/gcx/paintpen/CanvasView;
.super Landroid/view/View;
.source "CanvasView.java"

# interfaces
.implements Lcom/gcx/paintpen/NetClient$Listener;


# instance fields
.field private baseScale:F

.field private bitmap:Landroid/graphics/Bitmap;

.field private cfg:Lcom/gcx/paintpen/Config;

.field private final imgRect:Landroid/graphics/RectF;

.field private lastViewport:J

.field private lastX:F

.field private lastY:F

.field private net:Lcom/gcx/paintpen/NetClient;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private penDown:Z

.field private penId:I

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
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 34
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/gcx/paintpen/CanvasView;->paint:Landroid/graphics/Paint;

    .line 17
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    .line 19
    const/4 p1, 0x0

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->srcX:I

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->srcY:I

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->srcW:I

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->srcH:I

    .line 20
    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    .line 21
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    const/4 v1, 0x0

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 26
    iput-boolean p1, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    .line 27
    const/4 v2, -0x1

    iput v2, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    .line 28
    iput-boolean p1, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    .line 29
    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->lastX:F

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->lastY:F

    .line 30
    iput-boolean p1, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    .line 31
    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->pinchDist:F

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->pinchScale:F

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->pinchAX:F

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->pinchAY:F

    .line 32
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/gcx/paintpen/CanvasView;->lastViewport:J

    .line 34
    return-void
.end method

.method private static clampInt(FII)I
    .locals 0

    .line 142
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 143
    if-lt p0, p1, :cond_0

    move p1, p0

    .line 144
    :cond_0
    if-gt p1, p2, :cond_1

    move p2, p1

    .line 145
    :cond_1
    return p2
.end method

.method private clampPan()V
    .locals 8

    .line 95
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    mul-float v0, v0, v1

    .line 96
    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->srcW:I

    int-to-float v1, v1

    mul-float v1, v1, v0

    iget v2, p0, Lcom/gcx/paintpen/CanvasView;->srcH:I

    int-to-float v2, v2

    mul-float v2, v2, v0

    .line 97
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->originX()F

    move-result v3

    iget v4, p0, Lcom/gcx/paintpen/CanvasView;->srcX:I

    int-to-float v4, v4

    mul-float v4, v4, v0

    add-float/2addr v3, v4

    iget v4, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    add-float/2addr v3, v4

    .line 98
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->originY()F

    move-result v4

    iget v5, p0, Lcom/gcx/paintpen/CanvasView;->srcY:I

    int-to-float v5, v5

    mul-float v5, v5, v0

    add-float/2addr v4, v5

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    add-float/2addr v4, v0

    .line 99
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    .line 100
    const/4 v6, 0x0

    cmpl-float v7, v0, v6

    if-lez v7, :cond_3

    .line 101
    cmpl-float v7, v1, v0

    if-ltz v7, :cond_1

    .line 102
    cmpl-float v7, v3, v6

    if-lez v7, :cond_0

    iget v7, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    sub-float/2addr v7, v3

    iput v7, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    .line 103
    :cond_0
    add-float/2addr v3, v1

    cmpg-float v1, v3, v0

    if-gez v1, :cond_3

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    sub-float/2addr v0, v3

    add-float/2addr v1, v0

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    goto :goto_0

    .line 105
    :cond_1
    cmpg-float v7, v3, v6

    if-gez v7, :cond_2

    iget v7, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    sub-float/2addr v7, v3

    iput v7, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    .line 106
    :cond_2
    add-float/2addr v3, v1

    cmpl-float v1, v3, v0

    if-lez v1, :cond_3

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    sub-float/2addr v3, v0

    sub-float/2addr v1, v3

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    .line 109
    :cond_3
    :goto_0
    cmpl-float v0, v5, v6

    if-lez v0, :cond_7

    .line 110
    cmpl-float v0, v2, v5

    if-ltz v0, :cond_5

    .line 111
    cmpl-float v0, v4, v6

    if-lez v0, :cond_4

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    sub-float/2addr v0, v4

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 112
    :cond_4
    add-float/2addr v4, v2

    cmpg-float v0, v4, v5

    if-gez v0, :cond_7

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    sub-float/2addr v5, v4

    add-float/2addr v0, v5

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    goto :goto_1

    .line 114
    :cond_5
    cmpg-float v0, v4, v6

    if-gez v0, :cond_6

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    sub-float/2addr v0, v4

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 115
    :cond_6
    add-float/2addr v4, v2

    cmpl-float v0, v4, v5

    if-lez v0, :cond_7

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    sub-float/2addr v4, v5

    sub-float/2addr v0, v4

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 118
    :cond_7
    :goto_1
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->syncRect()V

    .line 119
    return-void
.end method

.method private static distance(Landroid/view/MotionEvent;II)F
    .locals 2

    .line 285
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

    .line 286
    mul-float v0, v0, v0

    mul-float p1, p1, p1

    add-float/2addr v0, p1

    float-to-double p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method private mapX(F)F
    .locals 2

    .line 132
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->syncRect()V

    .line 133
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    return v1

    .line 134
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

    .line 137
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->syncRect()V

    .line 138
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    return v1

    .line 139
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

    .line 82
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

    .line 83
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

    .line 76
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->srcW:I

    :goto_0
    int-to-float v0, v0

    .line 77
    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    if-lez v1, :cond_1

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->srcH:I

    :goto_1
    int-to-float v1, v1

    .line 78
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

    .line 79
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

    .line 80
    return-void

    .line 78
    :cond_2
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    return-void
.end method

.method private requestViewport()V
    .locals 7

    .line 156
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

    .line 157
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 158
    iget-wide v2, p0, Lcom/gcx/paintpen/CanvasView;->lastViewport:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    return-void

    .line 159
    :cond_0
    iput-wide v0, p0, Lcom/gcx/paintpen/CanvasView;->lastViewport:J

    .line 160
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

    .line 161
    invoke-direct {p0, v0}, Lcom/gcx/paintpen/CanvasView;->mapY(F)F

    move-result v0

    iget v2, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    add-int/lit8 v2, v2, -0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, v3, v2}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v0

    .line 162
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

    .line 163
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

    .line 164
    iget-object v4, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    sub-int/2addr v2, v1

    sub-int/2addr v3, v0

    invoke-virtual {v4, v1, v0, v2, v3}, Lcom/gcx/paintpen/NetClient;->sendViewport(IIII)V

    .line 165
    return-void

    .line 156
    :cond_1
    return-void
.end method

.method private sendEvent(Landroid/view/MotionEvent;III)V
    .locals 9

    .line 149
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    invoke-virtual {v0}, Lcom/gcx/paintpen/NetClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 150
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-direct {p0, v0}, Lcom/gcx/paintpen/CanvasView;->mapX(F)F

    move-result v0

    const/4 v1, 0x0

    const v2, 0xffff

    invoke-static {v0, v1, v2}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v5

    .line 151
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-direct {p0, p1}, Lcom/gcx/paintpen/CanvasView;->mapY(F)F

    move-result p1

    invoke-static {p1, v1, v2}, Lcom/gcx/paintpen/CanvasView;->clampInt(FII)I

    move-result v6

    .line 152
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

    .line 153
    return-void

    .line 149
    :cond_1
    return-void
.end method

.method private syncRect()V
    .locals 6

    .line 87
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    mul-float v0, v0, v1

    .line 88
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->originX()F

    move-result v1

    iget v2, p0, Lcom/gcx/paintpen/CanvasView;->srcX:I

    int-to-float v2, v2

    mul-float v2, v2, v0

    add-float/2addr v1, v2

    iget v2, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    add-float/2addr v1, v2

    .line 89
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->originY()F

    move-result v2

    iget v3, p0, Lcom/gcx/paintpen/CanvasView;->srcY:I

    int-to-float v3, v3

    mul-float v3, v3, v0

    add-float/2addr v2, v3

    iget v3, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    add-float/2addr v2, v3

    .line 90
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

    .line 91
    return-void
.end method


# virtual methods
.method public attach(Lcom/gcx/paintpen/NetClient;Lcom/gcx/paintpen/Config;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    iput-object p2, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    return-void
.end method

.method public detach()V
    .locals 1

    .line 40
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gcx/paintpen/CanvasView;->net:Lcom/gcx/paintpen/NetClient;

    iput-object v0, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    .line 41
    iput-object v0, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    .line 42
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->resetTransform()V

    .line 43
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 123
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 124
    const/16 v0, 0x14

    const/16 v1, 0x1a

    const/16 v2, 0x12

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 125
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    return-void

    .line 126
    :cond_0
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->syncRect()V

    .line 127
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/gcx/paintpen/CanvasView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 128
    return-void
.end method

.method public onFrame(IIIIIII[B)V
    .locals 0

    .line 55
    array-length p6, p8

    const/4 p7, 0x0

    invoke-static {p8, p7, p6}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object p6

    .line 56
    if-nez p6, :cond_0

    return-void

    .line 57
    :cond_0
    iput-object p6, p0, Lcom/gcx/paintpen/CanvasView;->bitmap:Landroid/graphics/Bitmap;

    .line 58
    const/4 p6, 0x1

    if-ne p1, p6, :cond_1

    .line 59
    iput p4, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    iput p5, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    .line 60
    iput p7, p0, Lcom/gcx/paintpen/CanvasView;->srcX:I

    iput p7, p0, Lcom/gcx/paintpen/CanvasView;->srcY:I

    iput p4, p0, Lcom/gcx/paintpen/CanvasView;->srcW:I

    iput p5, p0, Lcom/gcx/paintpen/CanvasView;->srcH:I

    goto :goto_0

    .line 62
    :cond_1
    iput p2, p0, Lcom/gcx/paintpen/CanvasView;->srcX:I

    iput p3, p0, Lcom/gcx/paintpen/CanvasView;->srcY:I

    iput p4, p0, Lcom/gcx/paintpen/CanvasView;->srcW:I

    iput p5, p0, Lcom/gcx/paintpen/CanvasView;->srcH:I

    .line 63
    iget p1, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    if-gtz p1, :cond_2

    add-int/2addr p2, p4

    iput p2, p0, Lcom/gcx/paintpen/CanvasView;->screenW:I

    add-int/2addr p3, p5

    iput p3, p0, Lcom/gcx/paintpen/CanvasView;->screenH:I

    .line 65
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->recalcBase()V

    .line 66
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->postInvalidate()V

    .line 67
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 71
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 72
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->recalcBase()V

    .line 73
    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .locals 0

    .line 51
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 170
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 171
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    .line 172
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    .line 173
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v3

    .line 174
    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-eq v3, v6, :cond_0

    const/4 v7, 0x4

    if-eq v3, v7, :cond_0

    const/4 v3, 0x0

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    .line 176
    :goto_0
    nop

    .line 177
    iget-object v7, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    const/4 v8, 0x6

    if-eqz v7, :cond_7

    iget-object v7, p0, Lcom/gcx/paintpen/CanvasView;->cfg:Lcom/gcx/paintpen/Config;

    iget-boolean v7, v7, Lcom/gcx/paintpen/Config;->stylusMode:Z

    if-eqz v7, :cond_7

    .line 178
    iget-boolean v7, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    const/16 v9, 0x10

    if-eqz v7, :cond_5

    .line 179
    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    .line 180
    const/4 v2, -0x1

    if-gez v1, :cond_2

    .line 181
    if-eq v0, v5, :cond_1

    if-eq v0, v8, :cond_1

    goto :goto_1

    .line 182
    :cond_1
    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    iput v2, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    .line 184
    :goto_1
    return v5

    .line 186
    :cond_2
    if-ne v0, v6, :cond_3

    .line 187
    invoke-direct {p0, p1, v1, v9, v5}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    goto :goto_2

    .line 188
    :cond_3
    if-eq v0, v5, :cond_4

    if-eq v0, v8, :cond_4

    goto :goto_2

    .line 189
    :cond_4
    invoke-direct {p0, p1, v1, v9, v6}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    .line 190
    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    iput v2, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    .line 192
    :goto_2
    return v5

    .line 194
    :cond_5
    if-nez v0, :cond_6

    if-eqz v3, :cond_6

    .line 195
    iput v2, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    .line 196
    invoke-direct {p0, p1, v1, v9, v4}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    .line 197
    return v5

    .line 200
    :cond_6
    const/4 v2, 0x0

    goto :goto_3

    .line 203
    :cond_7
    const/4 v2, 0x1

    :goto_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    .line 204
    const/4 v7, 0x5

    const/high16 v9, 0x40000000    # 2.0f

    if-ne v0, v7, :cond_8

    if-lt v3, v6, :cond_8

    .line 205
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    .line 206
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v4, v5}, Lcom/gcx/paintpen/CanvasView;->distance(Landroid/view/MotionEvent;II)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->pinchDist:F

    .line 207
    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->pinchScale:F

    .line 209
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    add-float/2addr v0, v1

    div-float/2addr v0, v9

    .line 210
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v1, p1

    div-float/2addr v1, v9

    .line 211
    invoke-direct {p0, v0}, Lcom/gcx/paintpen/CanvasView;->mapX(F)F

    move-result p1

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->pinchAX:F

    .line 212
    invoke-direct {p0, v1}, Lcom/gcx/paintpen/CanvasView;->mapY(F)F

    move-result p1

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->pinchAY:F

    .line 213
    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    .line 214
    return v5

    .line 216
    :cond_8
    if-ne v0, v8, :cond_b

    .line 217
    iget-boolean v7, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    if-eqz v7, :cond_b

    .line 218
    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    .line 221
    if-nez v1, :cond_9

    const/4 v4, 0x1

    .line 222
    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ge v4, v0, :cond_a

    .line 223
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->lastX:F

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->lastY:F

    .line 225
    :cond_a
    return v5

    .line 228
    :cond_b
    iget-boolean v7, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    if-eqz v7, :cond_e

    if-ne v0, v6, :cond_e

    if-lt v3, v6, :cond_e

    .line 229
    invoke-static {p1, v4, v5}, Lcom/gcx/paintpen/CanvasView;->distance(Landroid/view/MotionEvent;II)F

    move-result v0

    .line 230
    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->pinchScale:F

    mul-float v1, v1, v0

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->pinchDist:F

    div-float/2addr v1, v0

    .line 231
    const/high16 v0, 0x3e800000    # 0.25f

    cmpg-float v2, v1, v0

    if-gez v2, :cond_c

    const/high16 v1, 0x3e800000    # 0.25f

    .line 232
    :cond_c
    const/high16 v0, 0x40c00000    # 6.0f

    cmpl-float v2, v1, v0

    if-lez v2, :cond_d

    const/high16 v1, 0x40c00000    # 6.0f

    .line 233
    :cond_d
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    add-float/2addr v0, v2

    div-float/2addr v0, v9

    .line 234
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    add-float/2addr v2, p1

    div-float/2addr v2, v9

    .line 235
    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    .line 236
    iget p1, p0, Lcom/gcx/paintpen/CanvasView;->baseScale:F

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    mul-float p1, p1, v1

    .line 237
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->originX()F

    move-result v1

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/gcx/paintpen/CanvasView;->pinchAX:F

    mul-float v1, v1, p1

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    .line 238
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->originY()F

    move-result v0

    sub-float/2addr v2, v0

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->pinchAY:F

    mul-float v0, v0, p1

    sub-float/2addr v2, v0

    iput v2, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 239
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->clampPan()V

    .line 240
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->requestViewport()V

    .line 241
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->invalidate()V

    .line 242
    return v5

    .line 244
    :cond_e
    if-nez v0, :cond_f

    .line 245
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->lastX:F

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->lastY:F

    .line 246
    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    .line 247
    return v5

    .line 249
    :cond_f
    const/16 v3, 0x11

    if-ne v0, v6, :cond_13

    iget-boolean v7, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    if-nez v7, :cond_13

    .line 250
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iget v6, p0, Lcom/gcx/paintpen/CanvasView;->lastX:F

    sub-float/2addr v0, v6

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    iget v7, p0, Lcom/gcx/paintpen/CanvasView;->lastY:F

    sub-float/2addr v6, v7

    .line 251
    iget-boolean v7, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    if-nez v7, :cond_10

    mul-float v7, v0, v0

    mul-float v8, v6, v6

    add-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    const-wide/high16 v9, 0x4020000000000000L    # 8.0

    cmpl-double v11, v7, v9

    if-lez v11, :cond_10

    .line 252
    iput-boolean v5, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    .line 253
    if-eqz v2, :cond_10

    invoke-direct {p0, p1, v1, v3, v4}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    .line 255
    :cond_10
    iget-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    if-eqz v4, :cond_12

    .line 256
    iget v4, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    add-float/2addr v4, v0

    iput v4, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    iget v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    add-float/2addr v0, v6

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 257
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->clampPan()V

    .line 258
    if-eqz v2, :cond_11

    invoke-direct {p0, p1, v1, v3, v5}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    .line 259
    :cond_11
    invoke-direct {p0}, Lcom/gcx/paintpen/CanvasView;->requestViewport()V

    .line 261
    :cond_12
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->lastX:F

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/gcx/paintpen/CanvasView;->lastY:F

    .line 262
    invoke-virtual {p0}, Lcom/gcx/paintpen/CanvasView;->invalidate()V

    .line 263
    return v5

    .line 265
    :cond_13
    if-ne v0, v5, :cond_16

    .line 266
    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    .line 267
    if-eqz v2, :cond_15

    .line 268
    iget-boolean v0, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    if-eqz v0, :cond_14

    .line 269
    invoke-direct {p0, p1, v1, v3, v6}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    goto :goto_4

    .line 271
    :cond_14
    invoke-direct {p0, p1, v1, v3, v4}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    .line 272
    invoke-direct {p0, p1, v1, v3, v6}, Lcom/gcx/paintpen/CanvasView;->sendEvent(Landroid/view/MotionEvent;III)V

    .line 275
    :cond_15
    :goto_4
    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    .line 276
    return v5

    .line 278
    :cond_16
    const/4 p1, 0x3

    if-ne v0, p1, :cond_17

    .line 279
    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    iput-boolean v4, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    .line 281
    :cond_17
    return v5
.end method

.method public resetTransform()V
    .locals 2

    .line 46
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->userScale:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panX:F

    iput v0, p0, Lcom/gcx/paintpen/CanvasView;->panY:F

    .line 47
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/gcx/paintpen/CanvasView;->pinching:Z

    iput-boolean v1, p0, Lcom/gcx/paintpen/CanvasView;->touchDragging:Z

    iput-boolean v1, p0, Lcom/gcx/paintpen/CanvasView;->penDown:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/gcx/paintpen/CanvasView;->penId:I

    .line 48
    iget-object v1, p0, Lcom/gcx/paintpen/CanvasView;->imgRect:Landroid/graphics/RectF;

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 49
    return-void
.end method
