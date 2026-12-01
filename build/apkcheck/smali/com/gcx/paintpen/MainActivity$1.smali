.class Lcom/gcx/paintpen/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/gcx/paintpen/Discovery$HostListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gcx/paintpen/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gcx/paintpen/MainActivity;


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 69
    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$1;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onHost(Ljava/lang/String;I)V
    .locals 2

    .line 71
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$1;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v0}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgethomePanel(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    new-instance v1, Lcom/gcx/paintpen/MainActivity$1$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/gcx/paintpen/MainActivity$1$1;-><init>(Lcom/gcx/paintpen/MainActivity$1;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 74
    return-void
.end method
