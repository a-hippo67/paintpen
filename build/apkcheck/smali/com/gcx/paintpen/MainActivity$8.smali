.class Lcom/gcx/paintpen/MainActivity$8;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gcx/paintpen/MainActivity;->showSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gcx/paintpen/MainActivity;

.field final synthetic val$f:Landroid/widget/EditText;

.field final synthetic val$q:Landroid/widget/EditText;

.field final synthetic val$roi:Landroid/widget/CheckBox;

.field final synthetic val$s:Landroid/widget/EditText;

.field final synthetic val$stylus:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/MainActivity;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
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

    .line 370
    iput-object p2, p0, Lcom/gcx/paintpen/MainActivity$8;->val$stylus:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/gcx/paintpen/MainActivity$8;->val$roi:Landroid/widget/CheckBox;

    iput-object p4, p0, Lcom/gcx/paintpen/MainActivity$8;->val$q:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/gcx/paintpen/MainActivity$8;->val$f:Landroid/widget/EditText;

    iput-object p6, p0, Lcom/gcx/paintpen/MainActivity$8;->val$s:Landroid/widget/EditText;

    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 372
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$8;->val$stylus:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    iput-boolean p2, p1, Lcom/gcx/paintpen/Config;->stylusMode:Z

    .line 373
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$8;->val$roi:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    iput-boolean p2, p1, Lcom/gcx/paintpen/Config;->roiMode:Z

    .line 374
    :try_start_0
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$8;->val$q:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p1, Lcom/gcx/paintpen/Config;->quality:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 375
    :goto_0
    :try_start_1
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$8;->val$f:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p1, Lcom/gcx/paintpen/Config;->fps:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 376
    :goto_1
    :try_start_2
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$8;->val$s:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p1, Lcom/gcx/paintpen/Config;->scale:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception p1

    .line 377
    :goto_2
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->quality:I

    const/4 p2, 0x1

    if-ge p1, p2, :cond_0

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput p2, p1, Lcom/gcx/paintpen/Config;->quality:I

    .line 378
    :cond_0
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->quality:I

    const/16 v0, 0x64

    if-le p1, v0, :cond_1

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput v0, p1, Lcom/gcx/paintpen/Config;->quality:I

    .line 379
    :cond_1
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->fps:I

    if-ge p1, p2, :cond_2

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput p2, p1, Lcom/gcx/paintpen/Config;->fps:I

    .line 380
    :cond_2
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->fps:I

    const/16 p2, 0x3c

    if-le p1, p2, :cond_3

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput p2, p1, Lcom/gcx/paintpen/Config;->fps:I

    .line 381
    :cond_3
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->scale:I

    const/16 p2, 0xa

    if-ge p1, p2, :cond_4

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput p2, p1, Lcom/gcx/paintpen/Config;->scale:I

    .line 382
    :cond_4
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->scale:I

    if-le p1, v0, :cond_5

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput v0, p1, Lcom/gcx/paintpen/Config;->scale:I

    .line 383
    :cond_5
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-virtual {p1, p2}, Lcom/gcx/paintpen/Config;->save(Landroid/content/Context;)V

    .line 384
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetclient(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/NetClient;

    move-result-object p1

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetclient(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/NetClient;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$8;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p2}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/gcx/paintpen/NetClient;->sendConfig(Lcom/gcx/paintpen/Config;)V

    .line 385
    :cond_6
    return-void
.end method
