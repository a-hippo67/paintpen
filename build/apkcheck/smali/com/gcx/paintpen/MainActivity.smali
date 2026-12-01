.class public Lcom/gcx/paintpen/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field private static final C_BG:I = -0xd0b08

.field private static final C_CARD:I = -0x1

.field private static final C_DARK:I = -0xedebe6

.field private static final C_PRIMARY:I = -0xc29020

.field private static final C_PRIMARY_DARK:I = -0xd3aa48

.field private static final C_SUB:I = -0x948d80

.field private static final C_TEXT:I = -0xe0dbd0


# instance fields
.field private canvasPanel:Landroid/widget/LinearLayout;

.field private canvasStatus:Landroid/widget/TextView;

.field private final cfg:Lcom/gcx/paintpen/Config;

.field private client:Lcom/gcx/paintpen/NetClient;

.field private connecting:Z

.field private deviceList:Landroid/widget/LinearLayout;

.field private final found:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private homePanel:Landroid/widget/LinearLayout;

.field private homeStatus:Landroid/widget/TextView;

.field private hostEdit:Landroid/widget/EditText;

.field private port:I

.field private view:Lcom/gcx/paintpen/CanvasView;


# direct methods
.method static bridge synthetic -$$Nest$fgetcanvasPanel(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcom/gcx/paintpen/MainActivity;->canvasPanel:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcanvasStatus(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/gcx/paintpen/MainActivity;->canvasStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;
    .locals 0

    iget-object p0, p0, Lcom/gcx/paintpen/MainActivity;->cfg:Lcom/gcx/paintpen/Config;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetclient(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/NetClient;
    .locals 0

    iget-object p0, p0, Lcom/gcx/paintpen/MainActivity;->client:Lcom/gcx/paintpen/NetClient;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethomePanel(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcom/gcx/paintpen/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethomeStatus(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/gcx/paintpen/MainActivity;->homeStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethostEdit(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcom/gcx/paintpen/MainActivity;->hostEdit:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetport(Lcom/gcx/paintpen/MainActivity;)I
    .locals 0

    iget p0, p0, Lcom/gcx/paintpen/MainActivity;->port:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetview(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/CanvasView;
    .locals 0

    iget-object p0, p0, Lcom/gcx/paintpen/MainActivity;->view:Lcom/gcx/paintpen/CanvasView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputclient(Lcom/gcx/paintpen/MainActivity;Lcom/gcx/paintpen/NetClient;)V
    .locals 0

    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity;->client:Lcom/gcx/paintpen/NetClient;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputconnecting(Lcom/gcx/paintpen/MainActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/gcx/paintpen/MainActivity;->connecting:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputport(Lcom/gcx/paintpen/MainActivity;I)V
    .locals 0

    iput p1, p0, Lcom/gcx/paintpen/MainActivity;->port:I

    return-void
.end method

.method static bridge synthetic -$$Nest$maddDeviceCard(Lcom/gcx/paintpen/MainActivity;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/gcx/paintpen/MainActivity;->addDeviceCard(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mconnectNow(Lcom/gcx/paintpen/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/gcx/paintpen/MainActivity;->connectNow()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdisconnect(Lcom/gcx/paintpen/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/gcx/paintpen/MainActivity;->disconnect()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowSettings(Lcom/gcx/paintpen/MainActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/gcx/paintpen/MainActivity;->showSettings()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 38
    new-instance v0, Lcom/gcx/paintpen/Config;

    invoke-direct {v0}, Lcom/gcx/paintpen/Config;-><init>()V

    iput-object v0, p0, Lcom/gcx/paintpen/MainActivity;->cfg:Lcom/gcx/paintpen/Config;

    .line 39
    const/16 v0, 0x223d

    iput v0, p0, Lcom/gcx/paintpen/MainActivity;->port:I

    .line 40
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gcx/paintpen/MainActivity;->connecting:Z

    .line 41
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/gcx/paintpen/MainActivity;->found:Ljava/util/HashSet;

    return-void
.end method

.method private addDeviceCard(Ljava/lang/String;I)V
    .locals 10

    .line 200
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 201
    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity;->found:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 202
    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/gcx/paintpen/MainActivity;->deviceList:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 203
    iget-object v3, p0, Lcom/gcx/paintpen/MainActivity;->deviceList:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 204
    const-string v4, "none"

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v2, p0, Lcom/gcx/paintpen/MainActivity;->deviceList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    goto :goto_1

    .line 202
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 206
    :cond_2
    :goto_1
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 207
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 208
    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 209
    const/4 v3, -0x1

    const/high16 v4, 0x41600000    # 14.0f

    invoke-direct {p0, v3, v4}, Lcom/gcx/paintpen/MainActivity;->card(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 210
    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {p0, v5}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {p0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v8

    invoke-direct {p0, v5}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v7

    invoke-virtual {v2, v6, v8, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 211
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 213
    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {p0, v3}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v3

    iput v3, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 214
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 215
    const-string v7, "\u25cf"

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 216
    const v7, -0xcb38a7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 217
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 218
    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {p0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v7

    invoke-virtual {v3, v1, v1, v7, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 219
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 220
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u7535\u8111  "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 221
    const v8, -0xe0dbd0

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 222
    const/high16 v8, 0x41700000    # 15.0f

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 223
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 224
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 225
    const-string v9, "\u8fde\u63a5 \u203a"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 226
    const v9, -0xc29020

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 227
    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 228
    const v4, 0x800005

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 229
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 231
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 232
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 233
    invoke-virtual {v2, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    new-instance v1, Lcom/gcx/paintpen/MainActivity$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/gcx/paintpen/MainActivity$4;-><init>(Lcom/gcx/paintpen/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity;->deviceList:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity;->homeStatus:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u53d1\u73b0\u8bbe\u5907 "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    return-void
.end method

.method private buildCanvasPanel()Landroid/widget/LinearLayout;
    .locals 9

    .line 247
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 248
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 249
    const v1, -0xedebe6

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 250
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 252
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 253
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 254
    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 255
    const v3, -0xe1dbd0

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 256
    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v3}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v7

    invoke-direct {p0, v5}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v5

    invoke-virtual {v1, v4, v6, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 257
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/gcx/paintpen/MainActivity;->canvasStatus:Landroid/widget/TextView;

    .line 258
    iget-object v4, p0, Lcom/gcx/paintpen/MainActivity;->canvasStatus:Landroid/widget/TextView;

    const-string v5, "\u5df2\u8fde\u63a5"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 259
    iget-object v4, p0, Lcom/gcx/paintpen/MainActivity;->canvasStatus:Landroid/widget/TextView;

    const v5, -0x601948

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 260
    iget-object v4, p0, Lcom/gcx/paintpen/MainActivity;->canvasStatus:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 261
    iget-object v3, p0, Lcom/gcx/paintpen/MainActivity;->canvasStatus:Landroid/widget/TextView;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v6

    invoke-virtual {v3, v4, v2, v6, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 262
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 263
    const-string v4, "\u65ad\u5f00"

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 264
    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setTextColor(I)V

    .line 265
    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setTextSize(F)V

    .line 266
    const v6, -0xbbb29d

    invoke-direct {p0, v6, v5}, Lcom/gcx/paintpen/MainActivity;->card(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 267
    iget-object v5, p0, Lcom/gcx/paintpen/MainActivity;->canvasStatus:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 270
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    new-instance v1, Lcom/gcx/paintpen/CanvasView;

    invoke-direct {v1, p0}, Lcom/gcx/paintpen/CanvasView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/gcx/paintpen/MainActivity;->view:Lcom/gcx/paintpen/CanvasView;

    .line 274
    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity;->view:Lcom/gcx/paintpen/CanvasView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v2, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    new-instance v1, Lcom/gcx/paintpen/MainActivity$5;

    invoke-direct {v1, p0}, Lcom/gcx/paintpen/MainActivity$5;-><init>(Lcom/gcx/paintpen/MainActivity;)V

    invoke-virtual {v3, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 279
    return-object v0
.end method

.method private buildHomePanel()Landroid/widget/LinearLayout;
    .locals 17

    .line 80
    move-object/from16 v0, p0

    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 81
    const v2, -0xd0b08

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 82
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 83
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 84
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 85
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 89
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 90
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 91
    const/high16 v7, 0x41c00000    # 24.0f

    invoke-direct {v0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v8

    const/high16 v9, 0x42100000    # 36.0f

    invoke-direct {v0, v9}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v7

    const/high16 v10, 0x41e00000    # 28.0f

    invoke-direct {v0, v10}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v10

    invoke-virtual {v4, v8, v9, v7, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 92
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 93
    const v8, -0xd3aa48

    const v9, -0xc29020

    filled-new-array {v9, v8}, [I

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 94
    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    .line 95
    const/high16 v8, 0x41a00000    # 20.0f

    invoke-direct {v0, v8}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v10

    int-to-float v10, v10

    invoke-direct {v0, v8}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v11

    int-to-float v11, v11

    invoke-direct {v0, v8}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-direct {v0, v8}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v13

    int-to-float v13, v13

    const/16 v14, 0x8

    new-array v14, v14, [F

    const/4 v15, 0x0

    const/16 v16, 0x0

    aput v16, v14, v15

    aput v16, v14, v2

    const/4 v15, 0x2

    aput v16, v14, v15

    const/4 v15, 0x3

    aput v16, v14, v15

    const/4 v15, 0x4

    aput v10, v14, v15

    const/4 v10, 0x5

    aput v11, v14, v10

    const/4 v10, 0x6

    aput v12, v14, v10

    const/4 v10, 0x7

    aput v13, v14, v10

    invoke-virtual {v7, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 96
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 97
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 98
    const-string v10, "PaintPen"

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 100
    const/high16 v10, 0x41d00000    # 26.0f

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 101
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 102
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 103
    const-string v11, "\u5e73\u677f\u624b\u5199 \u00b7 \u7535\u8111\u5c4f\u5e55\u6620\u5c04"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    const v11, -0x22000001

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 105
    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 106
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 111
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 112
    const/high16 v7, 0x41800000    # 16.0f

    invoke-direct {v0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v12

    invoke-direct {v0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v14

    invoke-virtual {v4, v10, v12, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 113
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 116
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 117
    const-string v10, "\u5c40\u57df\u7f51\u8bbe\u5907"

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    const v10, -0x948d80

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 119
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 120
    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct {v0, v12}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v13

    const/high16 v14, 0x41000000    # 8.0f

    invoke-direct {v0, v14}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v12}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v8

    invoke-direct {v0, v14}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v14

    invoke-virtual {v3, v13, v15, v8, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 121
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 122
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/gcx/paintpen/MainActivity;->deviceList:Landroid/widget/LinearLayout;

    .line 123
    iget-object v3, v0, Lcom/gcx/paintpen/MainActivity;->deviceList:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 124
    iget-object v3, v0, Lcom/gcx/paintpen/MainActivity;->deviceList:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 126
    const-string v8, "\u6b63\u5728\u641c\u7d22\u2026\uff08\u540c\u4e00 WiFi \u4e0b\u81ea\u52a8\u53d1\u73b0\uff09"

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 128
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 129
    const-string v8, "none"

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 130
    iget-object v8, v0, Lcom/gcx/paintpen/MainActivity;->deviceList:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 134
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    const/high16 v8, 0x41600000    # 14.0f

    invoke-direct {v0, v5, v8}, Lcom/gcx/paintpen/MainActivity;->card(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 136
    invoke-direct {v0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v12

    invoke-virtual {v3, v13, v14, v15, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 137
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 139
    invoke-direct {v0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 140
    invoke-virtual {v4, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 143
    const-string v13, "\u624b\u52a8\u8fde\u63a5"

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    const v13, -0xe0dbd0

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 145
    const/high16 v13, 0x41700000    # 15.0f

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 146
    sget-object v14, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 147
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 149
    new-instance v12, Landroid/widget/EditText;

    invoke-direct {v12, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v12, v0, Lcom/gcx/paintpen/MainActivity;->hostEdit:Landroid/widget/EditText;

    .line 150
    iget-object v12, v0, Lcom/gcx/paintpen/MainActivity;->hostEdit:Landroid/widget/EditText;

    const-string v14, "\u7535\u8111 IP \u5730\u5740"

    invoke-virtual {v12, v14}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 151
    iget-object v12, v0, Lcom/gcx/paintpen/MainActivity;->hostEdit:Landroid/widget/EditText;

    invoke-virtual {v12, v13}, Landroid/widget/EditText;->setTextSize(F)V

    .line 152
    iget-object v12, v0, Lcom/gcx/paintpen/MainActivity;->hostEdit:Landroid/widget/EditText;

    invoke-virtual {v12, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 153
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 155
    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {v0, v6}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 156
    iget-object v13, v0, Lcom/gcx/paintpen/MainActivity;->hostEdit:Landroid/widget/EditText;

    invoke-virtual {v3, v13, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    new-instance v12, Landroid/widget/Button;

    invoke-direct {v12, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 159
    const-string v13, "\u8fde  \u63a5"

    invoke-virtual {v12, v13}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 160
    invoke-virtual {v12, v5}, Landroid/widget/Button;->setTextColor(I)V

    .line 161
    invoke-virtual {v12, v7}, Landroid/widget/Button;->setTextSize(F)V

    .line 162
    invoke-direct {v0, v9, v6}, Lcom/gcx/paintpen/MainActivity;->card(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 163
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    .line 164
    const/high16 v14, 0x42400000    # 48.0f

    invoke-direct {v0, v14}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v14

    invoke-direct {v13, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 165
    const/high16 v14, 0x41400000    # 12.0f

    invoke-direct {v0, v14}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v15

    iput v15, v13, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 166
    invoke-virtual {v3, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    new-instance v3, Lcom/gcx/paintpen/MainActivity$2;

    invoke-direct {v3, v0}, Lcom/gcx/paintpen/MainActivity$2;-><init>(Lcom/gcx/paintpen/MainActivity;)V

    invoke-virtual {v12, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    new-instance v3, Landroid/widget/Button;

    invoke-direct {v3, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 173
    const-string v12, "\u8bbe\u7f6e\uff08\u5e27\u7387 / \u8d28\u91cf / \u624b\u5199\u7b14 / ROI\uff09"

    invoke-virtual {v3, v12}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 174
    invoke-virtual {v3, v9}, Landroid/widget/Button;->setTextColor(I)V

    .line 175
    invoke-virtual {v3, v8}, Landroid/widget/Button;->setTextSize(F)V

    .line 176
    const v8, -0x171105

    invoke-direct {v0, v8, v6}, Lcom/gcx/paintpen/MainActivity;->card(IF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 177
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 178
    const/high16 v8, 0x42300000    # 44.0f

    invoke-direct {v0, v8}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v8

    invoke-direct {v6, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 179
    invoke-direct {v0, v14}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 180
    invoke-virtual {v4, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    new-instance v6, Lcom/gcx/paintpen/MainActivity$3;

    invoke-direct {v6, v0}, Lcom/gcx/paintpen/MainActivity$3;-><init>(Lcom/gcx/paintpen/MainActivity;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 185
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/gcx/paintpen/MainActivity;->homeStatus:Landroid/widget/TextView;

    .line 186
    iget-object v3, v0, Lcom/gcx/paintpen/MainActivity;->homeStatus:Landroid/widget/TextView;

    const-string v6, "\u672a\u8fde\u63a5"

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 187
    iget-object v3, v0, Lcom/gcx/paintpen/MainActivity;->homeStatus:Landroid/widget/TextView;

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 188
    iget-object v3, v0, Lcom/gcx/paintpen/MainActivity;->homeStatus:Landroid/widget/TextView;

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 189
    iget-object v3, v0, Lcom/gcx/paintpen/MainActivity;->homeStatus:Landroid/widget/TextView;

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-direct {v0, v6}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v8

    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {v0, v9}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v9

    invoke-direct {v0, v6}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v7}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v7

    invoke-virtual {v3, v8, v9, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 190
    iget-object v3, v0, Lcom/gcx/paintpen/MainActivity;->homeStatus:Landroid/widget/TextView;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 193
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 194
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    return-object v3
.end method

.method private card(IF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 48
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 49
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 50
    invoke-direct {p0, p2}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 51
    return-object v0
.end method

.method private connectNow()V
    .locals 6

    .line 283
    iget-boolean v0, p0, Lcom/gcx/paintpen/MainActivity;->connecting:Z

    if-eqz v0, :cond_0

    return-void

    .line 284
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gcx/paintpen/MainActivity;->connecting:Z

    .line 285
    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity;->hostEdit:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 286
    iget-object v2, p0, Lcom/gcx/paintpen/MainActivity;->homeStatus:Landroid/widget/TextView;

    iget v3, p0, Lcom/gcx/paintpen/MainActivity;->port:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8fde\u63a5\u4e2d "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " ..."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    new-array v0, v0, [Lcom/gcx/paintpen/NetClient;

    .line 288
    new-instance v2, Lcom/gcx/paintpen/NetClient;

    new-instance v3, Lcom/gcx/paintpen/MainActivity$6;

    invoke-direct {v3, p0, v0}, Lcom/gcx/paintpen/MainActivity$6;-><init>(Lcom/gcx/paintpen/MainActivity;[Lcom/gcx/paintpen/NetClient;)V

    invoke-direct {v2, v3}, Lcom/gcx/paintpen/NetClient;-><init>(Lcom/gcx/paintpen/NetClient$Listener;)V

    const/4 v3, 0x0

    aput-object v2, v0, v3

    .line 305
    aget-object v0, v0, v3

    .line 306
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/gcx/paintpen/MainActivity$7;

    invoke-direct {v3, p0, v0, v1}, Lcom/gcx/paintpen/MainActivity$7;-><init>(Lcom/gcx/paintpen/MainActivity;Lcom/gcx/paintpen/NetClient;Ljava/lang/String;)V

    const-string v0, "pp-connect"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 325
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 326
    return-void
.end method

.method private disconnect()V
    .locals 2

    .line 329
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity;->client:Lcom/gcx/paintpen/NetClient;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity;->client:Lcom/gcx/paintpen/NetClient;

    invoke-virtual {v0}, Lcom/gcx/paintpen/NetClient;->disconnect()V

    .line 330
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/gcx/paintpen/MainActivity;->client:Lcom/gcx/paintpen/NetClient;

    .line 331
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity;->view:Lcom/gcx/paintpen/CanvasView;

    invoke-virtual {v0}, Lcom/gcx/paintpen/CanvasView;->detach()V

    .line 332
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity;->canvasPanel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 333
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 334
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity;->homeStatus:Landroid/widget/TextView;

    const-string v1, "\u5df2\u65ad\u5f00"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 335
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 44
    invoke-virtual {p0}, Lcom/gcx/paintpen/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private showSettings()V
    .locals 12

    .line 347
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 348
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 349
    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v1

    const/4 v4, 0x0

    invoke-direct {p0, v4}, Lcom/gcx/paintpen/MainActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 350
    new-instance v7, Landroid/widget/CheckBox;

    invoke-direct {v7, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 351
    const-string v1, "\u624b\u5199\u7b14\u6a21\u5f0f\uff1a\u7b14=\u53f3\u952e\uff0c\u6309\u4e0b\u65f6\u5ffd\u7565\u89e6\u6478"

    invoke-virtual {v7, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 352
    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity;->cfg:Lcom/gcx/paintpen/Config;

    iget-boolean v1, v1, Lcom/gcx/paintpen/Config;->stylusMode:Z

    invoke-virtual {v7, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 353
    new-instance v8, Landroid/widget/CheckBox;

    invoke-direct {v8, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 354
    const-string v1, "ROI \u4f18\u5316\uff1a\u53ea\u4f20\u53ef\u89c1\u533a\u57df\uff08\u79fb\u52a8\u4f1a\u53d8\u6162\uff09"

    invoke-virtual {v8, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 355
    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity;->cfg:Lcom/gcx/paintpen/Config;

    iget-boolean v1, v1, Lcom/gcx/paintpen/Config;->roiMode:Z

    invoke-virtual {v8, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 356
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "JPEG \u8d28\u91cf (1-100)"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 357
    new-instance v9, Landroid/widget/EditText;

    invoke-direct {v9, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/gcx/paintpen/MainActivity;->cfg:Lcom/gcx/paintpen/Config;

    iget v2, v2, Lcom/gcx/paintpen/Config;->quality:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 358
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "\u5e27\u7387 FPS (1-60)"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 359
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iget-object v3, p0, Lcom/gcx/paintpen/MainActivity;->cfg:Lcom/gcx/paintpen/Config;

    iget v3, v3, Lcom/gcx/paintpen/Config;->fps:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 360
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "\u5206\u8fa8\u7387\u7f29\u653e % (10-100)"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 361
    new-instance v11, Landroid/widget/EditText;

    invoke-direct {v11, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iget-object v4, p0, Lcom/gcx/paintpen/MainActivity;->cfg:Lcom/gcx/paintpen/Config;

    iget v4, v4, Lcom/gcx/paintpen/Config;->scale:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 362
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 363
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 364
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 365
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 367
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 368
    const-string v2, "PaintPen \u8bbe\u7f6e"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 369
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v5, Lcom/gcx/paintpen/MainActivity$8;

    move-object v6, p0

    invoke-direct/range {v5 .. v11}, Lcom/gcx/paintpen/MainActivity$8;-><init>(Lcom/gcx/paintpen/MainActivity;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 370
    const-string v1, "\u4fdd\u5b58"

    invoke-virtual {v0, v1, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 387
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 388
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 389
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 1

    .line 339
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity;->client:Lcom/gcx/paintpen/NetClient;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity;->canvasPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 340
    invoke-direct {p0}, Lcom/gcx/paintpen/MainActivity;->disconnect()V

    goto :goto_0

    .line 342
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 344
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 56
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 57
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/gcx/paintpen/MainActivity;->requestWindowFeature(I)Z

    .line 58
    invoke-virtual {p0}, Lcom/gcx/paintpen/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 59
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity;->cfg:Lcom/gcx/paintpen/Config;

    invoke-virtual {p1, p0}, Lcom/gcx/paintpen/Config;->load(Landroid/content/Context;)V

    .line 61
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 62
    const v0, -0xd0b08

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 63
    invoke-direct {p0}, Lcom/gcx/paintpen/MainActivity;->buildHomePanel()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/gcx/paintpen/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    .line 64
    invoke-direct {p0}, Lcom/gcx/paintpen/MainActivity;->buildCanvasPanel()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/gcx/paintpen/MainActivity;->canvasPanel:Landroid/widget/LinearLayout;

    .line 65
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity;->homePanel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 66
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity;->canvasPanel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 67
    invoke-virtual {p0, p1}, Lcom/gcx/paintpen/MainActivity;->setContentView(Landroid/view/View;)V

    .line 69
    new-instance p1, Lcom/gcx/paintpen/MainActivity$1;

    invoke-direct {p1, p0}, Lcom/gcx/paintpen/MainActivity$1;-><init>(Lcom/gcx/paintpen/MainActivity;)V

    invoke-static {p0, p1}, Lcom/gcx/paintpen/Discovery;->start(Landroid/content/Context;Lcom/gcx/paintpen/Discovery$HostListener;)V

    .line 76
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 393
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity;->client:Lcom/gcx/paintpen/NetClient;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity;->client:Lcom/gcx/paintpen/NetClient;

    invoke-virtual {v0}, Lcom/gcx/paintpen/NetClient;->disconnect()V

    .line 394
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 395
    return-void
.end method
