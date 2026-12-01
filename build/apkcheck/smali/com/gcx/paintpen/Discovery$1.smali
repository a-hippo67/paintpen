.class Lcom/gcx/paintpen/Discovery$1;
.super Ljava/lang/Object;
.source "Discovery.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$DiscoveryListener;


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

.field final synthetic val$nm:Landroid/net/nsd/NsdManager;


# direct methods
.method constructor <init>(Landroid/net/nsd/NsdManager;Lcom/gcx/paintpen/Discovery$HostListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 20
    iput-object p1, p0, Lcom/gcx/paintpen/Discovery$1;->val$nm:Landroid/net/nsd/NsdManager;

    iput-object p2, p0, Lcom/gcx/paintpen/Discovery$1;->val$cb:Lcom/gcx/paintpen/Discovery$HostListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDiscoveryStarted(Ljava/lang/String;)V
    .locals 0

    .line 21
    return-void
.end method

.method public onDiscoveryStopped(Ljava/lang/String;)V
    .locals 0

    .line 22
    return-void
.end method

.method public onServiceFound(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 3

    .line 27
    iget-object v0, p0, Lcom/gcx/paintpen/Discovery$1;->val$nm:Landroid/net/nsd/NsdManager;

    new-instance v1, Lcom/gcx/paintpen/Discovery$1$1;

    iget-object v2, p0, Lcom/gcx/paintpen/Discovery$1;->val$cb:Lcom/gcx/paintpen/Discovery$HostListener;

    invoke-direct {v1, p0, v2}, Lcom/gcx/paintpen/Discovery$1$1;-><init>(Lcom/gcx/paintpen/Discovery$1;Lcom/gcx/paintpen/Discovery$HostListener;)V

    invoke-virtual {v0, p1, v1}, Landroid/net/nsd/NsdManager;->resolveService(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)V

    .line 35
    return-void
.end method

.method public onServiceLost(Landroid/net/nsd/NsdServiceInfo;)V
    .locals 0

    .line 25
    return-void
.end method

.method public onStartDiscoveryFailed(Ljava/lang/String;I)V
    .locals 0

    .line 23
    return-void
.end method

.method public onStopDiscoveryFailed(Ljava/lang/String;I)V
    .locals 0

    .line 24
    return-void
.end method
