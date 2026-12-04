.class Lcom/gcx/paintpen/MainActivity$8$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gcx/paintpen/MainActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gcx/paintpen/MainActivity$8;

.field final synthetic val$holder:[Lcom/gcx/paintpen/NetClient;

.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$nc:Lcom/gcx/paintpen/NetClient;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/MainActivity$8;ZLcom/gcx/paintpen/NetClient;Ljava/lang/String;[Lcom/gcx/paintpen/NetClient;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 310
    iput-boolean p2, p0, Lcom/gcx/paintpen/MainActivity$8$1;->val$ok:Z

    iput-object p3, p0, Lcom/gcx/paintpen/MainActivity$8$1;->val$nc:Lcom/gcx/paintpen/NetClient;

    iput-object p4, p0, Lcom/gcx/paintpen/MainActivity$8$1;->val$host:Ljava/lang/String;

    iput-object p5, p0, Lcom/gcx/paintpen/MainActivity$8$1;->val$holder:[Lcom/gcx/paintpen/NetClient;

    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 312
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    iget-object v0, v0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fputconnecting(Lcom/gcx/paintpen/MainActivity;Z)V

    .line 313
    iget-boolean v0, p0, Lcom/gcx/paintpen/MainActivity$8$1;->val$ok:Z

    if-eqz v0, :cond_0

    .line 314
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    iget-object v0, v0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    iget-object v2, p0, Lcom/gcx/paintpen/MainActivity$8$1;->val$nc:Lcom/gcx/paintpen/NetClient;

    invoke-static {v0, v2}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fputclient(Lcom/gcx/paintpen/MainActivity;Lcom/gcx/paintpen/NetClient;)V

    .line 315
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    iget-object v0, v0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v0}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetview(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/CanvasView;

    move-result-object v0

    iget-object v2, p0, Lcom/gcx/paintpen/MainActivity$8$1;->val$nc:Lcom/gcx/paintpen/NetClient;

    iget-object v3, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    iget-object v3, v3, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v3}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/gcx/paintpen/CanvasView;->attach(Lcom/gcx/paintpen/NetClient;Lcom/gcx/paintpen/Config;)V

    .line 316
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$8$1;->val$nc:Lcom/gcx/paintpen/NetClient;

    iget-object v2, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    iget-object v2, v2, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v2}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/gcx/paintpen/NetClient;->sendConfig(Lcom/gcx/paintpen/Config;)V

    .line 317
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    iget-object v0, v0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v0}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgethomePanel(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 318
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    iget-object v0, v0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v0}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcanvasPanel(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 319
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    iget-object v0, v0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    iget-object v1, v1, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object v1

    iget v1, v1, Lcom/gcx/paintpen/Config;->streams:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u63a7\u5236\u5df2\u8fde\u63a5\uff0c\u6b63\u5728\u5efa\u7acb "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u8def\u753b\u9762\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$mpublishStatus(Lcom/gcx/paintpen/MainActivity;Ljava/lang/String;)V

    .line 320
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    iget-object v0, v0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$8$1;->val$host:Ljava/lang/String;

    iget-object v2, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    iget-object v2, v2, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v2}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetport(Lcom/gcx/paintpen/MainActivity;)I

    move-result v2

    iget-object v3, p0, Lcom/gcx/paintpen/MainActivity$8$1;->val$holder:[Lcom/gcx/paintpen/NetClient;

    invoke-static {v0, v1, v2, v3}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$mstartStreams(Lcom/gcx/paintpen/MainActivity;Ljava/lang/String;I[Lcom/gcx/paintpen/NetClient;)V

    goto :goto_0

    .line 322
    :cond_0
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$8$1;->this$1:Lcom/gcx/paintpen/MainActivity$8;

    iget-object v0, v0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    const-string v1, "\u8fde\u63a5\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5 IP \u4e0e\u9632\u706b\u5899"

    invoke-static {v0, v1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$mpublishStatus(Lcom/gcx/paintpen/MainActivity;Ljava/lang/String;)V

    .line 324
    :goto_0
    return-void
.end method
