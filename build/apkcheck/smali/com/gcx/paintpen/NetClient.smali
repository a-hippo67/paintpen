.class public Lcom/gcx/paintpen/NetClient;
.super Ljava/lang/Object;
.source "NetClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gcx/paintpen/NetClient$Listener;
    }
.end annotation


# static fields
.field public static final ACTION_DOWN:I = 0x0

.field public static final ACTION_MOVE:I = 0x1

.field public static final ACTION_UP:I = 0x2

.field public static final MSG_CONFIG:I = 0x20

.field public static final MSG_FRAME_DIFF:I = 0x3

.field public static final MSG_FRAME_FULL:I = 0x1

.field public static final MSG_FRAME_ROI:I = 0x2

.field public static final MSG_PEN:I = 0x10

.field public static final MSG_PEN_BATCH:I = 0x13

.field public static final MSG_TOUCH:I = 0x11

.field public static final MSG_VIEWPORT:I = 0x12


# instance fields
.field private final control:Z

.field private final listener:Lcom/gcx/paintpen/NetClient$Listener;

.field private out:Ljava/io/OutputStream;

.field private final queue:Ljava/util/concurrent/ArrayBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ArrayBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private readerLoop:Ljava/lang/Runnable;

.field private volatile running:Z

.field private socket:Ljava/net/Socket;

.field private writerLoop:Ljava/lang/Runnable;


# direct methods
.method static bridge synthetic -$$Nest$fgetlistener(Lcom/gcx/paintpen/NetClient;)Lcom/gcx/paintpen/NetClient$Listener;
    .locals 0

    iget-object p0, p0, Lcom/gcx/paintpen/NetClient;->listener:Lcom/gcx/paintpen/NetClient$Listener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetout(Lcom/gcx/paintpen/NetClient;)Ljava/io/OutputStream;
    .locals 0

    iget-object p0, p0, Lcom/gcx/paintpen/NetClient;->out:Ljava/io/OutputStream;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetqueue(Lcom/gcx/paintpen/NetClient;)Ljava/util/concurrent/ArrayBlockingQueue;
    .locals 0

    iget-object p0, p0, Lcom/gcx/paintpen/NetClient;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrunning(Lcom/gcx/paintpen/NetClient;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/gcx/paintpen/NetClient;->running:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetsocket(Lcom/gcx/paintpen/NetClient;)Ljava/net/Socket;
    .locals 0

    iget-object p0, p0, Lcom/gcx/paintpen/NetClient;->socket:Ljava/net/Socket;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputrunning(Lcom/gcx/paintpen/NetClient;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/gcx/paintpen/NetClient;->running:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smreadFully(Ljava/io/DataInputStream;I)[B
    .locals 0

    invoke-static {p0, p1}, Lcom/gcx/paintpen/NetClient;->readFully(Ljava/io/DataInputStream;I)[B

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/gcx/paintpen/NetClient$Listener;)V
    .locals 1

    .line 45
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/gcx/paintpen/NetClient;-><init>(Lcom/gcx/paintpen/NetClient$Listener;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/gcx/paintpen/NetClient$Listener;Z)V
    .locals 2

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0x200

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/gcx/paintpen/NetClient;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 43
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gcx/paintpen/NetClient;->running:Z

    .line 97
    new-instance v0, Lcom/gcx/paintpen/NetClient$1;

    invoke-direct {v0, p0}, Lcom/gcx/paintpen/NetClient$1;-><init>(Lcom/gcx/paintpen/NetClient;)V

    iput-object v0, p0, Lcom/gcx/paintpen/NetClient;->writerLoop:Ljava/lang/Runnable;

    .line 112
    new-instance v0, Lcom/gcx/paintpen/NetClient$2;

    invoke-direct {v0, p0}, Lcom/gcx/paintpen/NetClient$2;-><init>(Lcom/gcx/paintpen/NetClient;)V

    iput-object v0, p0, Lcom/gcx/paintpen/NetClient;->readerLoop:Ljava/lang/Runnable;

    .line 47
    iput-object p1, p0, Lcom/gcx/paintpen/NetClient;->listener:Lcom/gcx/paintpen/NetClient$Listener;

    .line 48
    iput-boolean p2, p0, Lcom/gcx/paintpen/NetClient;->control:Z

    .line 49
    return-void
.end method

.method public static describe(Ljava/lang/Throwable;)Ljava/lang/String;
    .locals 10

    .line 54
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 55
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    .line 56
    const/4 v3, 0x0

    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_1

    const/4 v4, 0x3

    if-ge v3, v4, :cond_1

    .line 57
    if-nez v3, :cond_0

    const-string v4, " @ "

    goto :goto_1

    :cond_0
    const-string v4, " <- "

    :goto_1
    aget-object v5, v1, v3

    .line 58
    invoke-virtual {v5}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    aget-object v6, v1, v3

    invoke-virtual {v6}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v6

    aget-object v7, v1, v3

    .line 59
    invoke-virtual {v7}, Ljava/lang/StackTraceElement;->getFileName()Ljava/lang/String;

    move-result-object v7

    aget-object v8, v1, v3

    invoke-virtual {v8}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "("

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ":"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ")"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 56
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 61
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    .line 62
    if-eqz v1, :cond_2

    .line 63
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " | cause "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 65
    :cond_2
    const-string v1, "PaintPen"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 66
    return-object v0
.end method

.method private queueMsg(I[B)V
    .locals 2

    .line 168
    iget-boolean v0, p0, Lcom/gcx/paintpen/NetClient;->control:Z

    if-nez v0, :cond_0

    return-void

    .line 169
    :cond_0
    array-length v0, p2

    add-int/lit8 v0, v0, 0xc

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 170
    const/4 v1, 0x4

    new-array v1, v1, [B

    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 171
    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 172
    array-length p1, p2

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 173
    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 174
    iget-object p1, p0, Lcom/gcx/paintpen/NetClient;->queue:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 175
    return-void

    nop

    :array_0
    .array-data 1
        0x50t
        0x50t
        0x45t
        0x4et
    .end array-data
.end method

.method private static readFully(Ljava/io/DataInputStream;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    new-array v0, p1, [B

    .line 158
    const/4 v1, 0x0

    .line 159
    :goto_0
    if-ge v1, p1, :cond_1

    .line 160
    sub-int v2, p1, v1

    invoke-virtual {p0, v0, v1, v2}, Ljava/io/DataInputStream;->read([BII)I

    move-result v2

    .line 161
    if-ltz v2, :cond_0

    .line 162
    add-int/2addr v1, v2

    .line 163
    goto :goto_0

    .line 161
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    .line 164
    :cond_1
    return-object v0
.end method


# virtual methods
.method public connect(Ljava/lang/String;I)Z
    .locals 6

    .line 70
    iget-boolean v0, p0, Lcom/gcx/paintpen/NetClient;->control:Z

    const-string v1, ":"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gcx/paintpen/NetClient;->listener:Lcom/gcx/paintpen/NetClient$Listener;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u8fde\u63a5\u4e2d "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/gcx/paintpen/NetClient$Listener;->onStatus(Ljava/lang/String;)V

    .line 72
    :cond_0
    :try_start_0
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    iput-object v0, p0, Lcom/gcx/paintpen/NetClient;->socket:Ljava/net/Socket;

    .line 73
    iget-object v0, p0, Lcom/gcx/paintpen/NetClient;->socket:Ljava/net/Socket;

    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-direct {v2, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v3, 0xfa0

    invoke-virtual {v0, v2, v3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 74
    iget-object v0, p0, Lcom/gcx/paintpen/NetClient;->socket:Ljava/net/Socket;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 75
    iput-boolean v2, p0, Lcom/gcx/paintpen/NetClient;->running:Z

    .line 76
    iget-boolean v0, p0, Lcom/gcx/paintpen/NetClient;->control:Z

    if-eqz v0, :cond_1

    .line 77
    iget-object v0, p0, Lcom/gcx/paintpen/NetClient;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/gcx/paintpen/NetClient;->out:Ljava/io/OutputStream;

    .line 78
    new-instance v0, Ljava/lang/Thread;

    iget-object v3, p0, Lcom/gcx/paintpen/NetClient;->writerLoop:Ljava/lang/Runnable;

    const-string v4, "pp-writer"

    invoke-direct {v0, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 80
    :cond_1
    new-instance v0, Ljava/lang/Thread;

    iget-object v3, p0, Lcom/gcx/paintpen/NetClient;->readerLoop:Ljava/lang/Runnable;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "pp-reader-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 81
    iget-boolean v0, p0, Lcom/gcx/paintpen/NetClient;->control:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/gcx/paintpen/NetClient;->listener:Lcom/gcx/paintpen/NetClient$Listener;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u8fde\u63a5 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/gcx/paintpen/NetClient$Listener;->onStatus(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 82
    :cond_2
    return v2

    .line 83
    :catchall_0
    move-exception p1

    .line 84
    iget-boolean p2, p0, Lcom/gcx/paintpen/NetClient;->control:Z

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/gcx/paintpen/NetClient;->listener:Lcom/gcx/paintpen/NetClient$Listener;

    invoke-static {p1}, Lcom/gcx/paintpen/NetClient;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8fde\u63a5\u5931\u8d25: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/gcx/paintpen/NetClient$Listener;->onStatus(Ljava/lang/String;)V

    .line 85
    :cond_3
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/gcx/paintpen/NetClient;->running:Z

    .line 86
    return p1
.end method

.method public disconnect()V
    .locals 1

    .line 91
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/gcx/paintpen/NetClient;->running:Z

    .line 92
    :try_start_0
    iget-object v0, p0, Lcom/gcx/paintpen/NetClient;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gcx/paintpen/NetClient;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 93
    :cond_0
    :goto_0
    return-void
.end method

.method public isConnected()Z
    .locals 1

    .line 95
    iget-boolean v0, p0, Lcom/gcx/paintpen/NetClient;->running:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gcx/paintpen/NetClient;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/gcx/paintpen/NetClient;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public sendConfig(Lcom/gcx/paintpen/Config;)V
    .locals 4

    .line 207
    const/16 v0, 0x8

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 208
    iget-boolean v1, p1, Lcom/gcx/paintpen/Config;->roiMode:Z

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 209
    iget v1, p1, Lcom/gcx/paintpen/Config;->quality:I

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 210
    iget v1, p1, Lcom/gcx/paintpen/Config;->fps:I

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 211
    iget-boolean v1, p1, Lcom/gcx/paintpen/Config;->stylusMode:Z

    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 212
    iget v1, p1, Lcom/gcx/paintpen/Config;->scale:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 213
    iget-boolean v1, p1, Lcom/gcx/paintpen/Config;->batchPen:Z

    iget-boolean v2, p1, Lcom/gcx/paintpen/Config;->diffMode:Z

    const/4 v3, 0x2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    or-int/2addr v1, v2

    iget v2, p1, Lcom/gcx/paintpen/Config;->mouseMode:I

    and-int/lit8 v2, v2, 0x3

    shl-int/2addr v2, v3

    or-int/2addr v1, v2

    .line 215
    int-to-byte v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 216
    iget p1, p1, Lcom/gcx/paintpen/Config;->streams:I

    int-to-byte p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 217
    const/16 p1, 0x20

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/gcx/paintpen/NetClient;->queueMsg(I[B)V

    .line 218
    return-void
.end method

.method public sendEvent(IIIII)V
    .locals 2

    .line 179
    const/16 v0, 0xa

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 180
    int-to-short p2, p2

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    int-to-short p2, p3

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 181
    int-to-byte p2, p4

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    int-to-byte p2, p5

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 182
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 183
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/gcx/paintpen/NetClient;->queueMsg(I[B)V

    .line 184
    return-void
.end method

.method public sendPenBatch(Ljava/util/ArrayList;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "[I>;)V"
        }
    .end annotation

    .line 188
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 189
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    const/4 v1, 0x2

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v2, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 190
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    int-to-short v2, v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 191
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 192
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 193
    aget v5, v4, v2

    int-to-short v5, v5

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const/4 v5, 0x1

    aget v5, v4, v5

    int-to-short v5, v5

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 194
    aget v5, v4, v1

    int-to-byte v5, v5

    invoke-virtual {v0, v5}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v5, 0x3

    aget v4, v4, v5

    int-to-byte v4, v4

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 195
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 191
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 197
    :cond_0
    const/16 p1, 0x13

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/gcx/paintpen/NetClient;->queueMsg(I[B)V

    .line 198
    return-void

    .line 188
    :cond_1
    return-void
.end method

.method public sendViewport(IIII)V
    .locals 2

    .line 201
    const/16 v0, 0x10

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 202
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 203
    const/16 p1, 0x12

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/gcx/paintpen/NetClient;->queueMsg(I[B)V

    .line 204
    return-void
.end method
