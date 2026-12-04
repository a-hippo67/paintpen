.class Lcom/gcx/paintpen/MainActivity$1$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gcx/paintpen/MainActivity$1;->onHost(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gcx/paintpen/MainActivity$1;

.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$p:I


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/MainActivity$1;Ljava/lang/String;I)V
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

    .line 75
    iput-object p2, p0, Lcom/gcx/paintpen/MainActivity$1$1;->val$host:Ljava/lang/String;

    iput p3, p0, Lcom/gcx/paintpen/MainActivity$1$1;->val$p:I

    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$1$1;->this$1:Lcom/gcx/paintpen/MainActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 76
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$1$1;->this$1:Lcom/gcx/paintpen/MainActivity$1;

    iget-object v0, v0, Lcom/gcx/paintpen/MainActivity$1;->this$0:Lcom/gcx/paintpen/MainActivity;

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$1$1;->val$host:Ljava/lang/String;

    iget v2, p0, Lcom/gcx/paintpen/MainActivity$1$1;->val$p:I

    invoke-static {v0, v1, v2}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$maddDeviceCard(Lcom/gcx/paintpen/MainActivity;Ljava/lang/String;I)V

    return-void
.end method
