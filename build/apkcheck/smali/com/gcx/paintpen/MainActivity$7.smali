.class Lcom/gcx/paintpen/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gcx/paintpen/MainActivity;->connectNow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gcx/paintpen/MainActivity;

.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$nc:Lcom/gcx/paintpen/NetClient;


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/MainActivity;Lcom/gcx/paintpen/NetClient;Ljava/lang/String;)V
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

    .line 306
    iput-object p2, p0, Lcom/gcx/paintpen/MainActivity$7;->val$nc:Lcom/gcx/paintpen/NetClient;

    iput-object p3, p0, Lcom/gcx/paintpen/MainActivity$7;->val$host:Ljava/lang/String;

    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$7;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 308
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$7;->val$nc:Lcom/gcx/paintpen/NetClient;

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$7;->val$host:Ljava/lang/String;

    iget-object v2, p0, Lcom/gcx/paintpen/MainActivity$7;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v2}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetport(Lcom/gcx/paintpen/MainActivity;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/gcx/paintpen/NetClient;->connect(Ljava/lang/String;I)Z

    move-result v0

    .line 309
    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$7;->this$0:Lcom/gcx/paintpen/MainActivity;

    new-instance v2, Lcom/gcx/paintpen/MainActivity$7$1;

    iget-object v3, p0, Lcom/gcx/paintpen/MainActivity$7;->val$nc:Lcom/gcx/paintpen/NetClient;

    iget-object v4, p0, Lcom/gcx/paintpen/MainActivity$7;->val$host:Ljava/lang/String;

    invoke-direct {v2, p0, v0, v3, v4}, Lcom/gcx/paintpen/MainActivity$7$1;-><init>(Lcom/gcx/paintpen/MainActivity$7;ZLcom/gcx/paintpen/NetClient;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/gcx/paintpen/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 324
    return-void
.end method
