.class public Lcom/gcx/paintpen/Config;
.super Ljava/lang/Object;
.source "Config.java"


# static fields
.field private static final PREF:Ljava/lang/String; = "paintpen"


# instance fields
.field public batchPen:Z

.field public diffMode:Z

.field public fps:I

.field public mouseMode:I

.field public quality:I

.field public roiMode:Z

.field public scale:I

.field public streams:I

.field public stylusMode:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/gcx/paintpen/Config;->stylusMode:Z

    .line 8
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/gcx/paintpen/Config;->roiMode:Z

    .line 9
    iput-boolean v1, p0, Lcom/gcx/paintpen/Config;->diffMode:Z

    .line 10
    iput-boolean v1, p0, Lcom/gcx/paintpen/Config;->batchPen:Z

    .line 11
    const/16 v1, 0x50

    iput v1, p0, Lcom/gcx/paintpen/Config;->quality:I

    .line 12
    const/16 v1, 0xf

    iput v1, p0, Lcom/gcx/paintpen/Config;->fps:I

    .line 13
    const/16 v1, 0x64

    iput v1, p0, Lcom/gcx/paintpen/Config;->scale:I

    .line 14
    iput v0, p0, Lcom/gcx/paintpen/Config;->streams:I

    .line 15
    iput v0, p0, Lcom/gcx/paintpen/Config;->mouseMode:I

    return-void
.end method


# virtual methods
.method public load(Landroid/content/Context;)V
    .locals 3

    .line 20
    const-string v0, "paintpen"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 21
    const-string v0, "stylus"

    const/4 v2, 0x1

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gcx/paintpen/Config;->stylusMode:Z

    .line 22
    const-string v0, "roi"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gcx/paintpen/Config;->roiMode:Z

    .line 23
    const-string v0, "diff"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gcx/paintpen/Config;->diffMode:Z

    .line 24
    const-string v0, "batch"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/gcx/paintpen/Config;->batchPen:Z

    .line 25
    const-string v0, "quality"

    const/16 v1, 0x50

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/Config;->quality:I

    .line 26
    const-string v0, "fps"

    const/16 v1, 0xf

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/Config;->fps:I

    .line 27
    const-string v0, "scale"

    const/16 v1, 0x64

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/Config;->scale:I

    .line 28
    const-string v0, "streams"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/gcx/paintpen/Config;->streams:I

    .line 29
    const-string v0, "mouse"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/gcx/paintpen/Config;->mouseMode:I

    .line 30
    iget p1, p0, Lcom/gcx/paintpen/Config;->streams:I

    if-ge p1, v2, :cond_0

    iput v2, p0, Lcom/gcx/paintpen/Config;->streams:I

    .line 31
    :cond_0
    iget p1, p0, Lcom/gcx/paintpen/Config;->streams:I

    const/16 v0, 0xa

    if-le p1, v0, :cond_1

    iput v0, p0, Lcom/gcx/paintpen/Config;->streams:I

    .line 32
    :cond_1
    return-void
.end method

.method public save(Landroid/content/Context;)V
    .locals 2

    .line 35
    const-string v0, "paintpen"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 36
    const-string v0, "stylus"

    iget-boolean v1, p0, Lcom/gcx/paintpen/Config;->stylusMode:Z

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 37
    const-string v0, "roi"

    iget-boolean v1, p0, Lcom/gcx/paintpen/Config;->roiMode:Z

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 38
    const-string v0, "diff"

    iget-boolean v1, p0, Lcom/gcx/paintpen/Config;->diffMode:Z

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 39
    const-string v0, "batch"

    iget-boolean v1, p0, Lcom/gcx/paintpen/Config;->batchPen:Z

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 40
    const-string v0, "quality"

    iget v1, p0, Lcom/gcx/paintpen/Config;->quality:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 41
    const-string v0, "fps"

    iget v1, p0, Lcom/gcx/paintpen/Config;->fps:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 42
    const-string v0, "scale"

    iget v1, p0, Lcom/gcx/paintpen/Config;->scale:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 43
    const-string v0, "streams"

    iget v1, p0, Lcom/gcx/paintpen/Config;->streams:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 44
    const-string v0, "mouse"

    iget v1, p0, Lcom/gcx/paintpen/Config;->mouseMode:I

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 45
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 46
    return-void
.end method
