.class Lcom/gcx/paintpen/MainActivity$10;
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

.field final synthetic val$batch:Landroid/widget/CheckBox;

.field final synthetic val$diff:Landroid/widget/CheckBox;

.field final synthetic val$f:Landroid/widget/EditText;

.field final synthetic val$m0:Landroid/widget/RadioButton;

.field final synthetic val$m2:Landroid/widget/RadioButton;

.field final synthetic val$mg:Landroid/widget/RadioGroup;

.field final synthetic val$n:Landroid/widget/EditText;

.field final synthetic val$q:Landroid/widget/EditText;

.field final synthetic val$roi:Landroid/widget/CheckBox;

.field final synthetic val$s:Landroid/widget/EditText;

.field final synthetic val$stylus:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/MainActivity;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/RadioGroup;Landroid/widget/RadioButton;Landroid/widget/RadioButton;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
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
            null,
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

    .line 434
    iput-object p2, p0, Lcom/gcx/paintpen/MainActivity$10;->val$stylus:Landroid/widget/CheckBox;

    iput-object p3, p0, Lcom/gcx/paintpen/MainActivity$10;->val$diff:Landroid/widget/CheckBox;

    iput-object p4, p0, Lcom/gcx/paintpen/MainActivity$10;->val$batch:Landroid/widget/CheckBox;

    iput-object p5, p0, Lcom/gcx/paintpen/MainActivity$10;->val$roi:Landroid/widget/CheckBox;

    iput-object p6, p0, Lcom/gcx/paintpen/MainActivity$10;->val$mg:Landroid/widget/RadioGroup;

    iput-object p7, p0, Lcom/gcx/paintpen/MainActivity$10;->val$m0:Landroid/widget/RadioButton;

    iput-object p8, p0, Lcom/gcx/paintpen/MainActivity$10;->val$m2:Landroid/widget/RadioButton;

    iput-object p9, p0, Lcom/gcx/paintpen/MainActivity$10;->val$q:Landroid/widget/EditText;

    iput-object p10, p0, Lcom/gcx/paintpen/MainActivity$10;->val$f:Landroid/widget/EditText;

    iput-object p11, p0, Lcom/gcx/paintpen/MainActivity$10;->val$s:Landroid/widget/EditText;

    iput-object p12, p0, Lcom/gcx/paintpen/MainActivity$10;->val$n:Landroid/widget/EditText;

    iput-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 436
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$10;->val$stylus:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    iput-boolean p2, p1, Lcom/gcx/paintpen/Config;->stylusMode:Z

    .line 437
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$10;->val$diff:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    iput-boolean p2, p1, Lcom/gcx/paintpen/Config;->diffMode:Z

    .line 438
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$10;->val$batch:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    iput-boolean p2, p1, Lcom/gcx/paintpen/Config;->batchPen:Z

    .line 439
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$10;->val$roi:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    iput-boolean p2, p1, Lcom/gcx/paintpen/Config;->roiMode:Z

    .line 440
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->val$mg:Landroid/widget/RadioGroup;

    invoke-virtual {p1}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result p1

    .line 441
    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p2}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p2

    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$10;->val$m0:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->getId()I

    move-result v0

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/gcx/paintpen/MainActivity$10;->val$m2:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->getId()I

    move-result v0

    if-ne p1, v0, :cond_1

    const/4 p1, 0x2

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_0
    iput p1, p2, Lcom/gcx/paintpen/Config;->mouseMode:I

    .line 442
    :try_start_0
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$10;->val$q:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p1, Lcom/gcx/paintpen/Config;->quality:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 443
    :goto_1
    :try_start_1
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$10;->val$f:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p1, Lcom/gcx/paintpen/Config;->fps:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 444
    :goto_2
    :try_start_2
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$10;->val$s:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p1, Lcom/gcx/paintpen/Config;->scale:I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    move-exception p1

    .line 445
    :goto_3
    :try_start_3
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$10;->val$n:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p1, Lcom/gcx/paintpen/Config;->streams:I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_4

    :catch_3
    move-exception p1

    .line 446
    :goto_4
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->quality:I

    if-ge p1, v1, :cond_2

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput v1, p1, Lcom/gcx/paintpen/Config;->quality:I

    .line 447
    :cond_2
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->quality:I

    const/16 p2, 0x64

    if-le p1, p2, :cond_3

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput p2, p1, Lcom/gcx/paintpen/Config;->quality:I

    .line 448
    :cond_3
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->fps:I

    if-ge p1, v1, :cond_4

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput v1, p1, Lcom/gcx/paintpen/Config;->fps:I

    .line 449
    :cond_4
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->fps:I

    const/16 v0, 0x3c

    if-le p1, v0, :cond_5

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput v0, p1, Lcom/gcx/paintpen/Config;->fps:I

    .line 450
    :cond_5
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->scale:I

    const/16 v0, 0xa

    if-ge p1, v0, :cond_6

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput v0, p1, Lcom/gcx/paintpen/Config;->scale:I

    .line 451
    :cond_6
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->scale:I

    if-le p1, p2, :cond_7

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput p2, p1, Lcom/gcx/paintpen/Config;->scale:I

    .line 452
    :cond_7
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->streams:I

    if-ge p1, v1, :cond_8

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput v1, p1, Lcom/gcx/paintpen/Config;->streams:I

    .line 453
    :cond_8
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget p1, p1, Lcom/gcx/paintpen/Config;->streams:I

    if-le p1, v0, :cond_9

    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iput v0, p1, Lcom/gcx/paintpen/Config;->streams:I

    .line 454
    :cond_9
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgetcfg(Lcom/gcx/paintpen/MainActivity;)Lcom/gcx/paintpen/Config;

    move-result-object p1

    iget-object p2, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-virtual {p1, p2}, Lcom/gcx/paintpen/Config;->save(Landroid/content/Context;)V

    .line 455
    iget-object p1, p0, Lcom/gcx/paintpen/MainActivity$10;->this$0:Lcom/gcx/paintpen/MainActivity;

    invoke-static {p1}, Lcom/gcx/paintpen/MainActivity;->-$$Nest$fgethomeStatus(Lcom/gcx/paintpen/MainActivity;)Landroid/widget/TextView;

    move-result-object p1

    const-string p2, "\u5df2\u4fdd\u5b58\uff0c\u4e0b\u6b21\u8fde\u63a5\u65f6\u4e0b\u53d1\u5230\u7535\u8111"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 456
    return-void
.end method
