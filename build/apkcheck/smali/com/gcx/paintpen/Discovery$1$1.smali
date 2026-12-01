.class Lcom/gcx/paintpen/Discovery$1$1;
.super Ljava/lang/Object;
.source "Discovery.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$ResolveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gcx/paintpen/Discovery$1;->onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gcx/paintpen/Discovery$1;

.field final synthetic val$cb:Lcom/gcx/paintpen/Discovery$HostListener;


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/Discovery$1;Lcom/gcx/paintpen/Discovery$HostListener;)V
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

    .line 27
    iput-object p2, p0, Lcom/gcx/paintpen/Discovery$1$1;->val$cb:Lcom/gcx/paintpen/Discovery$HostListener;

    iput-object p1, p0, Lcom/gcx/paintpen/Discovery$1$1;->this$0:Lcom/gcx/paintpen/Discovery$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResolveFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .locals 0

    .line 28
    return-void
.end method

.method public onServiceResolved(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 2

    .line 30
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 31
    iget-object v0, p0, Lcom/gcx/paintpen/Discovery$1$1;->val$cb:Lcom/gcx/paintpen/Discovery$HostListener;

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getHost()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result p1

    invoke-interface {v0, v1, p1}, Lcom/gcx/paintpen/Discovery$HostListener;->onHost(Ljava/lang/String;I)V

    .line 33
    :cond_0
    return-void
.end method
