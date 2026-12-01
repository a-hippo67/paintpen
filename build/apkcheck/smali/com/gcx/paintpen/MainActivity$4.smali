.class Lcom/gcx/paintpen/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gcx/paintpen/MainActivity;->addDeviceCard(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gcx/paintpen/MainActivity;

.field final synthetic val$host:Ljava/lang/String;

.field final synthetic val$p:I


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/MainActivity;Ljava/lang/String;I)V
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

    .line 234
    iput-object p2, p0, Lcom/gcx/paintpen/MainActivity$4;->val$host:Ljava/lang/String;

    iput p3, p0, Lcom/gcx/paintpen/MainActivity$4;->val$p:I

    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$4;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 236
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$4;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgethostEdit(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$4;->val$host:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 237
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$4;->this$0:Lcom/gcx/paintpen/MainActivity;

    iget v0, p0, Lcom/gcx/paintpen/MainActivity$4;->val$p:I

    invoke-static {p1, v0}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fputport(Lcom/gcx/paintpen/MainActivity;I)V

    .line 238
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$4;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$mconnectNow(Lcom/gcx/paintpen/MainActivity;)V

    .line 239
    return-void
.end method
