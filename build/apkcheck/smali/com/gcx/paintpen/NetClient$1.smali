.class Lcom/gcx/paintpen/NetClient$1;
.super Ljava/lang/Object;
.source "NetClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gcx/paintpen/NetClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gcx/paintpen/NetClient;


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/NetClient;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 84
    iput-object p1, p0, Lcom/gcx/paintpen/NetClient$1;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 86
    nop

    :goto_0
    iget-object v0, p0, Lcom/gcx/paintpen/NetClient$1;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v0}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetrunning(Lcom/gcx/paintpen/NetClient;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 88
    :try_start_0
    iget-object v0, p0, Lcom/gcx/paintpen/NetClient$1;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v0}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetqueue(Lcom/gcx/paintpen/NetClient;)Ljava/util/concurrent/ArrayBlockingQueue;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/ArrayBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 89
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/gcx/paintpen/NetClient$1;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v1}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetout(Lcom/gcx/paintpen/NetClient;)Ljava/io/OutputStream;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/gcx/paintpen/NetClient$1;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v1}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetout(Lcom/gcx/paintpen/NetClient;)Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    :cond_0
    goto :goto_0

    .line 90
    :catchall_0
    move-exception v0

    .line 91
    iget-object v1, p0, Lcom/gcx/paintpen/NetClient$1;->this$0:Lcom/gcx/paintpen/NetClient;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fputrunning(Lcom/gcx/paintpen/NetClient;Z)V

    .line 92
    iget-object v1, p0, Lcom/gcx/paintpen/NetClient$1;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v1}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetlistener(Lcom/gcx/paintpen/NetClient;)Lcom/gcx/paintpen/NetClient$Listener;

    move-result-object v1

    invoke-static {v0}, Lcom/gcx/paintpen/NetClient;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u9001\u7ebf\u7a0b\u9000\u51fa: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/gcx/paintpen/NetClient$Listener;->onStatus(Ljava/lang/String;)V

    .line 93
    nop

    .line 96
    :cond_1
    return-void
.end method
