.class Lcom/gcx/paintpen/CanvasView$1;
.super Ljava/lang/Object;
.source "CanvasView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gcx/paintpen/CanvasView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gcx/paintpen/CanvasView;


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/CanvasView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 208
    iput-object p1, p0, Lcom/gcx/paintpen/CanvasView$1;->this$0:Lcom/gcx/paintpen/CanvasView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 210
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView$1;->this$0:Lcom/gcx/paintpen/CanvasView;

    invoke-static {v0}, Lcom/gcx/paintpen/CanvasView;->-$$Nest$fgetpenPending(Lcom/gcx/paintpen/CanvasView;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 211
    :cond_0
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView$1;->this$0:Lcom/gcx/paintpen/CanvasView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/gcx/paintpen/CanvasView;->-$$Nest$fputpenPending(Lcom/gcx/paintpen/CanvasView;Z)V

    .line 212
    iget-object v0, p0, Lcom/gcx/paintpen/CanvasView$1;->this$0:Lcom/gcx/paintpen/CanvasView;

    iget-object v2, p0, Lcom/gcx/paintpen/CanvasView$1;->this$0:Lcom/gcx/paintpen/CanvasView;

    invoke-static {v2}, Lcom/gcx/paintpen/CanvasView;->-$$Nest$fgetpenDownX(Lcom/gcx/paintpen/CanvasView;)I

    move-result v2

    iget-object v3, p0, Lcom/gcx/paintpen/CanvasView$1;->this$0:Lcom/gcx/paintpen/CanvasView;

    invoke-static {v3}, Lcom/gcx/paintpen/CanvasView;->-$$Nest$fgetpenDownY(Lcom/gcx/paintpen/CanvasView;)I

    move-result v3

    invoke-static {v0, v2, v3, v1}, Lcom/gcx/paintpen/CanvasView;->-$$Nest$msendPenAt(Lcom/gcx/paintpen/CanvasView;III)V

    .line 213
    return-void
.end method
