.class Lcom/gcx/paintpen/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gcx/paintpen/MainActivity;->startStreams(Ljava/lang/String;I[Lcom/gcx/paintpen/NetClient;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gcx/paintpen/MainActivity;

.field final synthetic val$holder:[Lcom/gcx/paintpen/NetClient;

.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$mainPort:I


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/MainActivity;[Lcom/gcx/paintpen/NetClient;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 332
    iput-object p2, p0, Lcom/gcx/paintpen/MainActivity$9;->val$holder:[Lcom/gcx/paintpen/NetClient;

    iput-object p3, p0, Lcom/gcx/paintpen/MainActivity$9;->val$host:Ljava/lang/String;

    iput p4, p0, Lcom/gcx/paintpen/MainActivity$9;->val$mainPort:I

    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$9;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 334
    const-wide/16 v0, 0x1f4

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 335
    :goto_0
    nop

    .line 336
    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :goto_1
    iget-object v3, p0, Lcom/gcx/paintpen/MainActivity$9;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v3}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object v3

    iget v3, v3, Lcom/gcx/paintpen/Config;->streams:I

    if-gt v1, v3, :cond_3

    .line 337
    nop

    .line 338
    nop

    .line 339
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2
    const/4 v5, 0x4

    if-ge v4, v5, :cond_1

    if-nez v3, :cond_1

    .line 340
    new-instance v5, Lcom/gcx/paintpen/NetClient;

    new-instance v6, Lcom/gcx/paintpen/MainActivity$9$1;

    iget-object v7, p0, Lcom/gcx/paintpen/MainActivity$9;->val$holder:[Lcom/gcx/paintpen/NetClient;

    invoke-direct {v6, p0, v7}, Lcom/gcx/paintpen/MainActivity$9$1;-><init>(Lcom/gcx/paintpen/MainActivity$9;[Lcom/gcx/paintpen/NetClient;)V

    invoke-direct {v5, v6, v0}, Lcom/gcx/paintpen/NetClient;-><init>(Lcom/gcx/paintpen/NetClient$Listener;Z)V

    .line 349
    iget-object v6, p0, Lcom/gcx/paintpen/MainActivity$9;->val$host:Ljava/lang/String;

    iget v7, p0, Lcom/gcx/paintpen/MainActivity$9;->val$mainPort:I

    add-int/2addr v7, v1

    invoke-virtual {v5, v6, v7}, Lcom/gcx/paintpen/NetClient;->connect(Ljava/lang/String;I)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 350
    move-object v3, v5

    goto :goto_3

    .line 352
    :cond_0
    const-wide/16 v5, 0x12c

    :try_start_1
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v5

    .line 339
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 355
    :cond_1
    if-eqz v3, :cond_2

    .line 356
    iget-object v4, p0, Lcom/gcx/paintpen/MainActivity$9;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v4}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetstreams(Lcom/gcx/paintpen/MainActivity;)Ljava/util/ArrayList;

    move-result-object v4

    monitor-enter v4

    :try_start_2
    iget-object v5, p0, Lcom/gcx/paintpen/MainActivity$9;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v5}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetstreams(Lcom/gcx/paintpen/MainActivity;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v4

    .line 357
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 356
    :goto_4
    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_0
    move-exception v0

    goto :goto_4

    .line 359
    :cond_2
    iget-object v3, p0, Lcom/gcx/paintpen/MainActivity$9;->this$0:Lcom/gcx/paintpen/MainActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u753b\u9762\u6d41 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u8fde\u63a5\u5931\u8d25"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$mpublishStatus(Lcom/gcx/paintpen/MainActivity;Ljava/lang/String;)V

    .line 336
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 362
    :cond_3
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$9;->this$0:Lcom/gcx/paintpen/MainActivity;

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$9;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object v1

    iget v1, v1, Lcom/gcx/paintpen/Config;->streams:I

    .line 363
    iget-object v3, p0, Lcom/gcx/paintpen/MainActivity$9;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v3}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object v3

    iget-boolean v3, v3, Lcom/gcx/paintpen/Config;->diffMode:Z

    if-eqz v3, :cond_4

    const-string v3, "\u5dee\u5206"

    goto :goto_6

    :cond_4
    const-string v3, "\u5168\u5e27"

    :goto_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5df2\u8fde\u63a5 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "/"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u8def\u753b\u9762 \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 362
    invoke-static {v0, v1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$mpublishStatus(Lcom/gcx/paintpen/MainActivity;Ljava/lang/String;)V

    .line 364
    return-void
.end method
