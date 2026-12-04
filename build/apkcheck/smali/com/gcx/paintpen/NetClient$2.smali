.class Lcom/gcx/paintpen/NetClient$2;
.super Ljava/lang/Object;
.source "NetClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gcx/paintpen/NetClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gcx/paintpen/NetClient;


# direct methods
.method constructor <init>(Lcom/gcx/paintpen/NetClient;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 112
    iput-object p1, p0, Lcom/gcx/paintpen/NetClient$2;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 20

    .line 115
    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_0
    new-instance v0, Ljava/io/DataInputStream;

    iget-object v3, v1, Lcom/gcx/paintpen/NetClient$2;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v3}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetsocket(Lcom/gcx/paintpen/NetClient;)Ljava/net/Socket;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 116
    :goto_0
    iget-object v3, v1, Lcom/gcx/paintpen/NetClient$2;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v3}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetrunning(Lcom/gcx/paintpen/NetClient;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 117
    const/4 v3, 0x4

    invoke-static {v0, v3}, Lcom/gcx/paintpen/NetClient;->-$$Nest$smreadFully(Ljava/io/DataInputStream;I)[B

    move-result-object v4

    .line 118
    aget-byte v5, v4, v2

    const/16 v6, 0x50

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-ne v5, v6, :cond_3

    aget-byte v5, v4, v9

    if-ne v5, v6, :cond_3

    aget-byte v5, v4, v8

    const/16 v6, 0x45

    if-ne v5, v6, :cond_3

    aget-byte v5, v4, v7

    const/16 v6, 0x4e

    if-ne v5, v6, :cond_3

    .line 123
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    .line 124
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    .line 125
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    .line 126
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v3

    .line 127
    if-ltz v3, :cond_2

    const/high16 v4, 0x1000000

    if-gt v3, v4, :cond_2

    .line 131
    invoke-static {v0, v3}, Lcom/gcx/paintpen/NetClient;->-$$Nest$smreadFully(Ljava/io/DataInputStream;I)[B

    move-result-object v4

    .line 132
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    sget-object v6, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v5, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v5

    .line 133
    if-ne v11, v9, :cond_4

    .line 134
    const/16 v6, 0x14

    if-ge v3, v6, :cond_0

    goto :goto_0

    .line 135
    :cond_0
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v14

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v15

    .line 136
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v16

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v17

    .line 137
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v18

    .line 138
    iget-object v5, v1, Lcom/gcx/paintpen/NetClient$2;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v5}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetlistener(Lcom/gcx/paintpen/NetClient;)Lcom/gcx/paintpen/NetClient$Listener;

    move-result-object v10

    .line 139
    invoke-static {v4, v6, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v19

    .line 138
    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-interface/range {v10 .. v19}, Lcom/gcx/paintpen/NetClient$Listener;->onFrame(IIIIIIII[B)V

    goto/16 :goto_2

    .line 142
    :cond_1
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v12

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v13

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v14

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v15

    .line 143
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v16

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v17

    .line 144
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v18

    .line 145
    iget-object v5, v1, Lcom/gcx/paintpen/NetClient$2;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v5}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetlistener(Lcom/gcx/paintpen/NetClient;)Lcom/gcx/paintpen/NetClient$Listener;

    move-result-object v10

    .line 146
    invoke-static {v4, v6, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v19

    .line 145
    invoke-interface/range {v10 .. v19}, Lcom/gcx/paintpen/NetClient$Listener;->onFrame(IIIIIIII[B)V

    .line 148
    :goto_1
    goto/16 :goto_0

    .line 128
    :cond_2
    iget-object v0, v1, Lcom/gcx/paintpen/NetClient$2;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v0}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetlistener(Lcom/gcx/paintpen/NetClient;)Lcom/gcx/paintpen/NetClient$Listener;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u534f\u8bae\u9519\u8bef: len="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " type="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/gcx/paintpen/NetClient$Listener;->onStatus(Ljava/lang/String;)V

    .line 129
    goto :goto_3

    .line 119
    :cond_3
    iget-object v0, v1, Lcom/gcx/paintpen/NetClient$2;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v0}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetlistener(Lcom/gcx/paintpen/NetClient;)Lcom/gcx/paintpen/NetClient$Listener;

    move-result-object v0

    const-string v5, "%02x%02x%02x%02x"

    aget-byte v6, v4, v2

    .line 120
    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    aget-byte v10, v4, v9

    invoke-static {v10}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v10

    aget-byte v11, v4, v8

    invoke-static {v11}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    aget-byte v4, v4, v7

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v6, v3, v2

    aput-object v10, v3, v9

    aput-object v11, v3, v8

    aput-object v4, v3, v7

    .line 119
    invoke-static {v5, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u534f\u8bae\u9519\u8bef: magic="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/gcx/paintpen/NetClient$Listener;->onStatus(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    goto :goto_3

    .line 140
    :cond_4
    if-eq v11, v8, :cond_5

    if-eq v11, v7, :cond_5

    :goto_2
    goto :goto_1

    .line 141
    :cond_5
    const/16 v6, 0x1c

    if-ge v3, v6, :cond_1

    goto/16 :goto_0

    .line 151
    :cond_6
    :goto_3
    goto :goto_4

    .line 149
    :catchall_0
    move-exception v0

    .line 150
    iget-object v3, v1, Lcom/gcx/paintpen/NetClient$2;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v3}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetrunning(Lcom/gcx/paintpen/NetClient;)Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, v1, Lcom/gcx/paintpen/NetClient$2;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v3}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fgetlistener(Lcom/gcx/paintpen/NetClient;)Lcom/gcx/paintpen/NetClient$Listener;

    move-result-object v3

    invoke-static {v0}, Lcom/gcx/paintpen/NetClient;->describe(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8fde\u63a5\u65ad\u5f00: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Lcom/gcx/paintpen/NetClient$Listener;->onStatus(Ljava/lang/String;)V

    .line 152
    :cond_7
    :goto_4
    iget-object v0, v1, Lcom/gcx/paintpen/NetClient$2;->this$0:Lcom/gcx/paintpen/NetClient;

    invoke-static {v0, v2}, Lcom/gcx/paintpen/NetClient;->-$$Nest$fputrunning(Lcom/gcx/paintpen/NetClient;Z)V

    .line 153
    return-void
.end method
