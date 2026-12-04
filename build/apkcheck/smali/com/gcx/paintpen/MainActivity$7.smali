.class Lcom/gcx/paintpen/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/gcx/paintpen/NetClient$Listener;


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


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/MainActivity;[Lcom/gcx/paintpen/NetClient;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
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
    iput-object p2, p0, Lcom/gcx/paintpen/MainActivity$7;->val$holder:[Lcom/gcx/paintpen/NetClient;

    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$7;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFrame(IIIIIIII[B)V
    .locals 11

    .line 299
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$7;->val$holder:[Lcom/gcx/paintpen/NetClient;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$7;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetclient(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/NetClient;

    move-result-object v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$7;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v0}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetview(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/CanvasView;

    move-result-object v1

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object/from16 v10, p9

    invoke-virtual/range {v1 .. v10}, Lcom/gcx/paintpen/CanvasView;->onFrame(IIIIIIII[B)V

    .line 300
    :cond_0
    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .locals 2

    .line 302
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$7;->val$holder:[Lcom/gcx/paintpen/NetClient;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$7;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetclient(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/NetClient;

    move-result-object v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$7;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v0, p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$mpublishStatus(Lcom/gcx/paintpen/MainActivity;Ljava/lang/String;)V

    .line 303
    :cond_0
    return-void
.end method
