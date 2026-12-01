.class Lcom/gcx/paintpen/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gcx/paintpen/MainActivity;->buildCanvasPanel()Landroid/widget/LinearLayout;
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

    .line 276
    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$5;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 277
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$5;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$mdisconnect(Lcom/gcx/paintpen/MainActivity;)V

    return-void
.end method
