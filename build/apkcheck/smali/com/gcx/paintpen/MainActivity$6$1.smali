.class Lcom/gcx/paintpen/MainActivity$6$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gcx/paintpen/MainActivity$6;->onStatus(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gcx/paintpen/MainActivity$6;

.field final synthetic val$holder:[Lcom/gcx/paintpen/NetClient;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/MainActivity$6;[Lcom/gcx/paintpen/NetClient;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 296
    iput-object p2, p0, Lcom/gcx/paintpen/MainActivity$6$1;->val$holder:[Lcom/gcx/paintpen/NetClient;

    iput-object p3, p0, Lcom/gcx/paintpen/MainActivity$6$1;->val$msg:Ljava/lang/String;

    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$6$1;->this$1:Lcom/gcx/paintpen/MainActivity$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 298
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$6$1;->val$holder:[Lcom/gcx/paintpen/NetClient;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$6$1;->this$1:Lcom/gcx/paintpen/MainActivity$6;

    iget-object v1, v1, Lcom/gcx/paintpen/MainActivity$6;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetclient(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/NetClient;

    move-result-object v1

    if-eq v0, v1, :cond_0

    return-void

    .line 299
    :cond_0
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$6$1;->this$1:Lcom/gcx/paintpen/MainActivity$6;

    iget-object v0, v0, Lcom/gcx/paintpen/MainActivity$6;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v0}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgethomeStatus(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$6$1;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 300
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$6$1;->this$1:Lcom/gcx/paintpen/MainActivity$6;

    iget-object v0, v0, Lcom/gcx/paintpen/MainActivity$6;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v0}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcanvasStatus(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$6$1;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 301
    return-void
.end method
