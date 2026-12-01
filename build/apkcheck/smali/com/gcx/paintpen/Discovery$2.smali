.class Lcom/gcx/paintpen/Discovery$2;
.super Ljava/lang/Object;
.source "Discovery.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gcx/paintpen/Discovery;->start(Landroid/content/Context;Lcom/gcx/paintpen/Discovery$HostListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cb:Lcom/gcx/paintpen/Discovery$HostListener;


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/Discovery$HostListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 39
    iput-object p1, p0, Lcom/gcx/paintpen/Discovery$2;->val$cb:Lcom/gcx/paintpen/Discovery$HostListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 41
    nop

    .line 43
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/DatagramSocket;

    const/16 v2, 0x223e

    invoke-direct {v1, v2}, Ljava/net/DatagramSocket;-><init>(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 44
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {v1, v0}, Ljava/net/DatagramSocket;->setBroadcast(Z)V

    .line 46
    :goto_0
    const/16 v0, 0x100

    new-array v2, v0, [B

    .line 47
    new-instance v3, Ljava/net/DatagramPacket;

    invoke-direct {v3, v2, v0}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 48
    invoke-virtual {v1, v3}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    .line 49
    new-instance v0, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v2

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getLength()I

    move-result v4

    const/4 v5, 0x0

    invoke-direct {v0, v2, v5, v4}, Ljava/lang/String;-><init>([BII)V

    .line 50
    const-string v2, "PAINTPEN1:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_0

    .line 52
    const/16 v2, 0xa

    :try_start_2
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 53
    iget-object v2, p0, Lcom/gcx/paintpen/Discovery$2;->val$cb:Lcom/gcx/paintpen/Discovery$HostListener;

    invoke-virtual {v3}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Lcom/gcx/paintpen/Discovery$HostListener;->onHost(Ljava/lang/String;I)V
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 54
    :catch_0
    move-exception v0

    :goto_1
    nop

    .line 56
    :cond_0
    goto :goto_0

    .line 59
    :catchall_0
    move-exception v0

    goto :goto_2

    .line 57
    :catch_1
    move-exception v0

    move-object v0, v1

    goto :goto_3

    .line 59
    :catchall_1
    move-exception v1

    move-object v6, v1

    move-object v1, v0

    move-object v0, v6

    :goto_2
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V

    .line 60
    :cond_1
    throw v0

    .line 57
    :catch_2
    move-exception v1

    .line 59
    :goto_3
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    .line 61
    :cond_2
    return-void
.end method
