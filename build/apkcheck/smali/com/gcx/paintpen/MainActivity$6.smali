.class Lcom/gcx/paintpen/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gcx/paintpen/MainActivity;->publishStatus(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gcx/paintpen/MainActivity;

.field final synthetic val$msg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/MainActivity;Ljava/lang/String;)V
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

    .line 283
    iput-object p2, p0, Lcom/gcx/paintpen/MainActivity$6;->val$msg:Ljava/lang/String;

    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$6;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 285
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$6;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v0}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgethomeStatus(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$6;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 286
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$6;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {v0}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcanvasStatus(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/gcx/paintpen/MainActivity$6;->val$msg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    return-void
.end method
