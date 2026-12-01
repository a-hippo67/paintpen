.class public Lcom/gcx/paintpen/Discovery;
.super Ljava/lang/Object;
.source "Discovery.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gcx/paintpen/Discovery$HostListener;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static start(Landroid/content/Context;Lcom/gcx/paintpen/Discovery$HostListener;)V
    .locals 3

    .line 17
    const-string v0, "servicediscovery"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/nsd/NsdManager;

    .line 19
    :try_start_0
    const-string v0, "_paintpen._tcp"

    new-instance v1, Lcom/gcx/paintpen/Discovery$1;

    invoke-direct {v1, p0, p1}, Lcom/gcx/paintpen/Discovery$1;-><init>(Landroid/net/nsd/NsdManager;Lcom/gcx/paintpen/Discovery$HostListener;)V

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v2, v1}, Landroid/net/nsd/NsdManager;->discoverServices(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 37
    :catch_0
    move-exception p0

    :goto_0
    nop

    .line 39
    new-instance p0, Ljava/lang/Thread;

    new-instance v0, Lcom/gcx/paintpen/Discovery$2;

    invoke-direct {v0, p1}, Lcom/gcx/paintpen/Discovery$2;-><init>(Lcom/gcx/paintpen/Discovery$HostListener;)V

    const-string p1, "pp-discovery"

    invoke-direct {p0, v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 62
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 63
    return-void
.end method
