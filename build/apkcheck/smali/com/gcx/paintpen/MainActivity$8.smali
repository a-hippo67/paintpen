.class Lcom/gcx/paintpen/MainActivity$8;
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

.field final synthetic val$holder:[Lcom/gcx/paintpen/NetClient;

.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$nc:Lcom/gcx/paintpen/NetClient;


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/MainActivity;Lcom/gcx/paintpen/NetClient;Ljava/lang/String;[Lcom/gcx/paintpen/NetClient;)V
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

    .line 307
    iput-object p2, p0, Lcom/gcx/paintpen/MainActivity$8;->val$nc:Lcom/gcx/paintpen/NetClient;

    iput-object p3, p0, Lcom/gcx/paintpen/MainActivity$8;->val$host:Ljava/lang/String;

    iput-object p4, p0, Lcom/gcx/paintpen/MainActivity$8;->val$holder:[Lcom/gcx/paintpen/NetClient;

    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 309
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$8;->val$nc:Lcom/gcx/paintpen/NetClient;

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$8;->val$host:Ljava/lang/String;

    iget-object v2, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v2}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetport(Lcom/gcx/paintpen/MainActivity;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/gcx/paintpen/NetClient;->connect(Ljava/lang/String;I)Z

    move-result v5

    .line 310
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    new-instance v3, Lcom/gcx/paintpen/MainActivity$8$1;

    iget-object v6, p0, Lcom/gcx/paintpen/MainActivity$8;->val$nc:Lcom/gcx/paintpen/NetClient;

    iget-object v7, p0, Lcom/gcx/paintpen/MainActivity$8;->val$host:Ljava/lang/String;

    iget-object v8, p0, Lcom/gcx/paintpen/MainActivity$8;->val$holder:[Lcom/gcx/paintpen/NetClient;

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/gcx/paintpen/MainActivity$8$1;-><init>(Lcom/gcx/paintpen/MainActivity$8;ZLcom/gcx/paintpen/NetClient;Ljava/lang/String;[Lcom/gcx/paintpen/NetClient;)V

    invoke-virtual {v0, v3}, Lcom/gcx/paintpen/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 326
    return-void
.end method
