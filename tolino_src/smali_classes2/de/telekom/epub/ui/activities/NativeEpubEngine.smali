.class public final Lde/telekom/epub/ui/activities/NativeEpubEngine;
.super Ljava/lang/Object;
.source "NativeEpubEngine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;,
        Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;,
        Lde/telekom/epub/ui/activities/NativeEpubEngine$SearchHit;
    }
.end annotation


# static fields
.field private static final ASSET_DIR:Ljava/lang/String; = "native-reader"

.field private static final LUA_GLOBALSINDEX:I = -0x2712

.field private static final RTLD_GLOBAL:I = 0x2

.field private static final RTLD_NOW:I = 0x0

.field private static final TAG:Ljava/lang/String; = "TOLINO_NATIVE"

.field private static final UTF8:Ljava/nio/charset/Charset;

.field private static libLock:Ljava/lang/Object;

.field private static libsLoaded:Z


# instance fields
.field private L:Lcom/sun/jna/Pointer;

.field private final context:Landroid/content/Context;

.field private height:I

.field private initialized:Z

.field private lastUserFonts:Ljava/lang/String;

.field private luaGetField:Lcom/sun/jna/Function;

.field private luaPcall:Lcom/sun/jna/Function;

.field private luaPushBoolean:Lcom/sun/jna/Function;

.field private luaPushInteger:Lcom/sun/jna/Function;

.field private luaPushLstring:Lcom/sun/jna/Function;

.field private luaSetTop:Lcom/sun/jna/Function;

.field private luaToInteger:Lcom/sun/jna/Function;

.field private luaToNumber:Lcom/sun/jna/Function;

.field private luaTolstring:Lcom/sun/jna/Function;

.field private width:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 32
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->UTF8:Ljava/nio/charset/Charset;

    .line 33
    const/4 v0, 0x0

    sput-boolean v0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->libsLoaded:Z

    .line 34
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->libLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->context:Landroid/content/Context;

    .line 81
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->ensureLibraries(Landroid/content/Context;)V

    .line 82
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->createState()V

    .line 83
    return-void
.end method

.method private callBytes(Ljava/lang/String;[Ljava/lang/Object;)[B
    .registers 14

    .line 527
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->invoke(Ljava/lang/String;[Ljava/lang/Object;I)I

    .line 528
    new-instance p1, Lcom/sun/jna/Memory;

    const-wide/16 v1, 0x4

    invoke-direct {p1, v1, v2}, Lcom/sun/jna/Memory;-><init>(J)V

    .line 529
    iget-object p2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaTolstring:Lcom/sun/jna/Function;

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    const/4 v3, 0x0

    .line 531
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 529
    aput-object v2, v1, v3

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v0

    const/4 v2, 0x2

    aput-object p1, v1, v2

    invoke-virtual {p2, v1}, Lcom/sun/jna/Function;->invokePointer([Ljava/lang/Object;)Lcom/sun/jna/Pointer;

    move-result-object v5

    .line 530
    if-nez v5, :cond_38

    .line 531
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaSetTop:Lcom/sun/jna/Function;

    new-array p2, v2, [Ljava/lang/Object;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v1, p2, v3

    aput-object v4, p2, v0

    invoke-virtual {p1, p2}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    .line 532
    const/4 p1, 0x0

    return-object p1

    .line 534
    :cond_38
    const-wide/16 v6, 0x0

    invoke-virtual {p1, v6, v7}, Lcom/sun/jna/Memory;->getInt(J)I

    move-result v10

    .line 535
    new-array p1, v10, [B

    .line 536
    if-lez v10, :cond_49

    const-wide/16 v6, 0x0

    const/4 v9, 0x0

    move-object v8, p1

    invoke-virtual/range {v5 .. v10}, Lcom/sun/jna/Pointer;->read(J[BII)V

    .line 537
    :cond_49
    iget-object p2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaSetTop:Lcom/sun/jna/Function;

    new-array v1, v2, [Ljava/lang/Object;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v2, v1, v3

    aput-object v4, v1, v0

    invoke-virtual {p2, v1}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    .line 538
    return-object p1
.end method

.method private callInt(Ljava/lang/String;[Ljava/lang/Object;)I
    .registers 7

    .line 506
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->invoke(Ljava/lang/String;[Ljava/lang/Object;I)I

    .line 507
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaToInteger:Lcom/sun/jna/Function;

    const/4 p2, 0x2

    new-array v1, p2, [Ljava/lang/Object;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v0

    invoke-virtual {p1, v1}, Lcom/sun/jna/Function;->invokeInt([Ljava/lang/Object;)I

    move-result p1

    .line 508
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaSetTop:Lcom/sun/jna/Function;

    new-array p2, p2, [Ljava/lang/Object;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v2, p2, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, p2, v0

    invoke-virtual {v1, p2}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    .line 509
    return p1
.end method

.method private callNumber(Ljava/lang/String;[Ljava/lang/Object;)D
    .registers 8

    .line 513
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->invoke(Ljava/lang/String;[Ljava/lang/Object;I)I

    .line 514
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaToNumber:Lcom/sun/jna/Function;

    const/4 p2, 0x2

    new-array v1, p2, [Ljava/lang/Object;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v0

    invoke-virtual {p1, v1}, Lcom/sun/jna/Function;->invokeDouble([Ljava/lang/Object;)D

    move-result-wide v1

    .line 515
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaSetTop:Lcom/sun/jna/Function;

    new-array p2, p2, [Ljava/lang/Object;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v4, p2, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, p2, v0

    invoke-virtual {p1, p2}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    .line 516
    return-wide v1
.end method

.method private callString(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 7

    .line 520
    const/4 v0, 0x1

    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->invoke(Ljava/lang/String;[Ljava/lang/Object;I)I

    .line 521
    const/4 p1, -0x1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaString(I)Ljava/lang/String;

    move-result-object p1

    .line 522
    iget-object p2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaSetTop:Lcom/sun/jna/Function;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v0

    invoke-virtual {p2, v1}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    .line 523
    return-object p1
.end method

.method private callVoid(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 5

    .line 542
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->invoke(Ljava/lang/String;[Ljava/lang/Object;I)I

    .line 543
    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaSetTop:Lcom/sun/jna/Function;

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v1, p2, v0

    const/4 v1, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p2, v1

    invoke-virtual {p1, p2}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    .line 544
    return-void
.end method

.method private copyAssetIfMissing(Ljava/lang/String;Ljava/io/File;)V
    .registers 8

    .line 568
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_11

    return-void

    .line 570
    :cond_11
    :try_start_11
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->openAsset(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->readBytesFromStream(Ljava/io/InputStream;)[B

    move-result-object v0

    .line 571
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 572
    if-eqz v1, :cond_28

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_28

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 573
    :cond_28
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 574
    invoke-virtual {v1, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 575
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_33} :catch_35

    .line 578
    nop

    .line 579
    return-void

    .line 576
    :catch_35
    move-exception p2

    .line 577
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "cannot copy asset "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private createState()V
    .registers 13

    .line 122
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    .line 123
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/libluajit.so"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sun/jna/NativeLibrary;->getInstance(Ljava/lang/String;)Lcom/sun/jna/NativeLibrary;

    move-result-object v0

    .line 124
    const-string v1, "luaL_newstate"

    invoke-virtual {v0, v1}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v1

    .line 125
    const-string v2, "luaL_openlibs"

    invoke-virtual {v0, v2}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v2

    .line 126
    const-string v3, "luaL_loadbuffer"

    invoke-virtual {v0, v3}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v3

    .line 127
    const-string v4, "lua_getfield"

    invoke-virtual {v0, v4}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v4

    iput-object v4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaGetField:Lcom/sun/jna/Function;

    .line 128
    const-string v4, "lua_pushinteger"

    invoke-virtual {v0, v4}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v4

    iput-object v4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaPushInteger:Lcom/sun/jna/Function;

    .line 129
    const-string v4, "lua_pushboolean"

    invoke-virtual {v0, v4}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v4

    iput-object v4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaPushBoolean:Lcom/sun/jna/Function;

    .line 130
    const-string v4, "lua_pushlstring"

    invoke-virtual {v0, v4}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v4

    iput-object v4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaPushLstring:Lcom/sun/jna/Function;

    .line 131
    const-string v4, "lua_pcall"

    invoke-virtual {v0, v4}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v4

    iput-object v4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaPcall:Lcom/sun/jna/Function;

    .line 132
    const-string v4, "lua_tolstring"

    invoke-virtual {v0, v4}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v4

    iput-object v4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaTolstring:Lcom/sun/jna/Function;

    .line 133
    const-string v4, "lua_tointeger"

    invoke-virtual {v0, v4}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v4

    iput-object v4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaToInteger:Lcom/sun/jna/Function;

    .line 134
    const-string v4, "lua_tonumber"

    invoke-virtual {v0, v4}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v4

    iput-object v4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaToNumber:Lcom/sun/jna/Function;

    .line 135
    const-string v4, "lua_settop"

    invoke-virtual {v0, v4}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaSetTop:Lcom/sun/jna/Function;

    .line 137
    const/4 v0, 0x0

    .line 150
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 137
    new-array v5, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v5}, Lcom/sun/jna/Function;->invokePointer([Ljava/lang/Object;)Lcom/sun/jna/Pointer;

    move-result-object v1

    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    .line 138
    if-eqz v1, :cond_12d

    .line 139
    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v1, v6, v0

    invoke-virtual {v2, v6}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    .line 141
    const-string v1, "native-reader/engine.lua"

    invoke-direct {p0, v1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->openAsset(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->readBytesFromStream(Ljava/io/InputStream;)[B

    move-result-object v1

    .line 142
    new-instance v2, Lcom/sun/jna/Memory;

    array-length v6, v1

    add-int/2addr v6, v5

    int-to-long v6, v6

    invoke-direct {v2, v6, v7}, Lcom/sun/jna/Memory;-><init>(J)V

    .line 143
    const-wide/16 v7, 0x0

    const/4 v10, 0x0

    array-length v11, v1

    move-object v6, v2

    move-object v9, v1

    invoke-virtual/range {v6 .. v11}, Lcom/sun/jna/Memory;->write(J[BII)V

    .line 144
    array-length v6, v1

    int-to-long v6, v6

    invoke-virtual {v2, v6, v7, v0}, Lcom/sun/jna/Memory;->setByte(JB)V

    .line 145
    const-string v6, "@native_reader.lua"

    invoke-static {v6}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->cstring(Ljava/lang/String;)Lcom/sun/jna/Memory;

    move-result-object v6

    .line 146
    const/4 v7, 0x4

    new-array v8, v7, [Ljava/lang/Object;

    iget-object v9, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v9, v8, v0

    aput-object v2, v8, v5

    array-length v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v8, v2

    const/4 v1, 0x3

    aput-object v6, v8, v1

    invoke-virtual {v3, v8}, Lcom/sun/jna/Function;->invokeInt([Ljava/lang/Object;)I

    move-result v3

    .line 147
    const/4 v6, -0x1

    if-nez v3, :cond_110

    .line 150
    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaPcall:Lcom/sun/jna/Function;

    new-array v7, v7, [Ljava/lang/Object;

    iget-object v8, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v8, v7, v0

    aput-object v4, v7, v5

    aput-object v4, v7, v2

    aput-object v4, v7, v1

    invoke-virtual {v3, v7}, Lcom/sun/jna/Function;->invokeInt([Ljava/lang/Object;)I

    move-result v1

    .line 151
    if-nez v1, :cond_f3

    .line 154
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaSetTop:Lcom/sun/jna/Function;

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v3, v2, v0

    aput-object v4, v2, v5

    invoke-virtual {v1, v2}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    .line 155
    return-void

    .line 152
    :cond_f3
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "run engine.lua failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, v6}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 148
    :cond_110
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "load engine.lua failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, v6}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 138
    :cond_12d
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "luaL_newstate failed"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static cstring(Ljava/lang/String;)Lcom/sun/jna/Memory;
    .registers 8

    .line 86
    sget-object v0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    .line 87
    new-instance v0, Lcom/sun/jna/Memory;

    array-length v1, p0

    add-int/lit8 v1, v1, 0x1

    int-to-long v1, v1

    invoke-direct {v0, v1, v2}, Lcom/sun/jna/Memory;-><init>(J)V

    .line 88
    const-wide/16 v2, 0x0

    const/4 v5, 0x0

    array-length v6, p0

    move-object v1, v0

    move-object v4, p0

    invoke-virtual/range {v1 .. v6}, Lcom/sun/jna/Memory;->write(J[BII)V

    .line 89
    array-length p0, p0

    int-to-long v1, p0

    const/4 p0, 0x0

    invoke-virtual {v0, v1, v2, p0}, Lcom/sun/jna/Memory;->setByte(JB)V

    .line 90
    return-object v0
.end method

.method private static ensureLibraries(Landroid/content/Context;)V
    .registers 11

    .line 94
    sget-object v0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->libLock:Ljava/lang/Object;

    monitor-enter v0

    .line 95
    :try_start_3
    sget-boolean v1, Lde/telekom/epub/ui/activities/NativeEpubEngine;->libsLoaded:Z

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    .line 96
    :cond_9
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d7

    .line 98
    :try_start_f
    const-string v1, "/system/lib/libdl.so"

    invoke-static {v1}, Lcom/sun/jna/NativeLibrary;->getInstance(Ljava/lang/String;)Lcom/sun/jna/NativeLibrary;

    move-result-object v1

    .line 99
    const-string v2, "dlopen"

    invoke-virtual {v1, v2}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v2

    .line 100
    const-string v3, "dlerror"

    invoke-virtual {v1, v3}, Lcom/sun/jna/NativeLibrary;->getFunction(Ljava/lang/String;)Lcom/sun/jna/Function;

    move-result-object v1

    .line 101
    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "/libluajit.so"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 102
    invoke-static {v5}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->cstring(Ljava/lang/String;)Lcom/sun/jna/Memory;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v7, 0x1

    aput-object v5, v4, v7

    .line 101
    invoke-virtual {v2, v4}, Lcom/sun/jna/Function;->invokePointer([Ljava/lang/Object;)Lcom/sun/jna/Pointer;

    move-result-object v4

    .line 103
    const-wide/16 v8, 0x0

    if-nez v4, :cond_75

    .line 104
    new-array p0, v6, [Ljava/lang/Object;

    invoke-virtual {v1, p0}, Lcom/sun/jna/Function;->invokePointer([Ljava/lang/Object;)Lcom/sun/jna/Pointer;

    move-result-object p0

    .line 105
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dlopen libluajit failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p0, :cond_65

    const-string p0, "?"

    goto :goto_69

    :cond_65
    invoke-virtual {p0, v8, v9}, Lcom/sun/jna/Pointer;->getString(J)Ljava/lang/String;

    move-result-object p0

    :goto_69
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 107
    :cond_75
    new-array v4, v3, [Ljava/lang/Object;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v5, "/libkoreader-monolibtic.so"

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 108
    invoke-static {p0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->cstring(Ljava/lang/String;)Lcom/sun/jna/Memory;

    move-result-object p0

    aput-object p0, v4, v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    aput-object p0, v4, v7

    .line 107
    invoke-virtual {v2, v4}, Lcom/sun/jna/Function;->invokePointer([Ljava/lang/Object;)Lcom/sun/jna/Pointer;

    move-result-object p0

    .line 109
    if-nez p0, :cond_c4

    .line 110
    new-array p0, v6, [Ljava/lang/Object;

    invoke-virtual {v1, p0}, Lcom/sun/jna/Function;->invokePointer([Ljava/lang/Object;)Lcom/sun/jna/Pointer;

    move-result-object p0

    .line 111
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dlopen monolibtic failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-nez p0, :cond_b4

    const-string p0, "?"

    goto :goto_b8

    :cond_b4
    invoke-virtual {p0, v8, v9}, Lcom/sun/jna/Pointer;->getString(J)Ljava/lang/String;

    move-result-object p0

    :goto_b8
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 113
    :cond_c4
    sput-boolean v7, Lde/telekom/epub/ui/activities/NativeEpubEngine;->libsLoaded:Z
    :try_end_c6
    .catchall {:try_start_f .. :try_end_c6} :catchall_c9

    .line 117
    nop

    .line 118
    :try_start_c7
    monitor-exit v0

    .line 119
    return-void

    .line 114
    :catchall_c9
    move-exception p0

    .line 115
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "library load failed"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 116
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 118
    :catchall_d7
    move-exception p0

    monitor-exit v0
    :try_end_d9
    .catchall {:try_start_c7 .. :try_end_d9} :catchall_d7

    throw p0
.end method

.method private ensureUserFontsRegistered()V
    .registers 6

    .line 67
    const-string v0, "TOLINO_NATIVE"

    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->userFontList()Ljava/lang/String;

    move-result-object v1

    .line 68
    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->lastUserFonts:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    return-void

    .line 69
    :cond_f
    iput-object v1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->lastUserFonts:Ljava/lang/String;

    .line 70
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_18

    return-void

    .line 72
    :cond_18
    :try_start_18
    const-string v2, "tr_add_fonts"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    invoke-direct {p0, v2, v3}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callInt(Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v1

    .line 73
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "user fonts registered="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3a
    .catchall {:try_start_18 .. :try_end_3a} :catchall_3b

    .line 76
    goto :goto_41

    .line 74
    :catchall_3b
    move-exception v1

    .line 75
    const-string v2, "user fonts register failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 77
    :goto_41
    return-void
.end method

.method private fontList()Ljava/lang/String;
    .registers 58

    .line 195
    const-string v0, "DroidSerif-Regular.ttf"

    const-string v1, "DroidSerif-Bold.ttf"

    const-string v2, "DroidSerif-Italic.ttf"

    const-string v3, "DroidSerif-BoldItalic.ttf"

    const-string v4, "DroidSans.ttf"

    const-string v5, "DroidSans-Bold.ttf"

    const-string v6, "DroidSansMono.ttf"

    const-string v7, "DroidSansFallback.ttf"

    const-string v8, "DroidNaskh-Regular.ttf"

    const-string v9, "FiraSansOT-Regular.otf"

    const-string v10, "FiraSansOT-Bold.otf"

    const-string v11, "FiraSansOT-Italic.otf"

    const-string v12, "FiraSansOT-BoldItalic.otf"

    const-string v13, "NotoSans-Regular.ttf"

    const-string v14, "NotoSans-Bold.ttf"

    const-string v15, "NotoSans-Italic.ttf"

    const-string v16, "NotoSans-BoldItalic.ttf"

    const-string v17, "Vollkorn-Regular.otf"

    const-string v18, "Vollkorn-Bold.otf"

    const-string v19, "Vollkorn-Italic.otf"

    const-string v20, "Vollkorn-BoldItalic.otf"

    const-string v21, "Vollkorn-Medium.otf"

    const-string v22, "Vollkorn-SemiBold.otf"

    const-string v23, "Vollkorn-ExtraBold.otf"

    const-string v24, "Vollkorn-Black.otf"

    const-string v25, "BitterPro-Regular.otf"

    const-string v26, "BitterPro-Bold.otf"

    const-string v27, "BitterPro-Italic.otf"

    const-string v28, "BitterPro-BoldItalic.otf"

    const-string v29, "BitterPro-Medium.otf"

    const-string v30, "BitterPro-SemiBold.otf"

    const-string v31, "BitterPro-ExtraBold.otf"

    const-string v32, "BitterPro-Black.otf"

    const-string v33, "BitterPro-Light.otf"

    const-string v34, "Atkinson-Hyperlegible-Regular-102.otf"

    const-string v35, "Atkinson-Hyperlegible-Bold-102.otf"

    const-string v36, "Atkinson-Hyperlegible-Italic-102.otf"

    const-string v37, "Atkinson-Hyperlegible-BoldItalic-102.otf"

    const-string v38, "OpenDyslexic-Regular.otf"

    const-string v39, "OpenDyslexic-Bold.otf"

    const-string v40, "OpenDyslexic-Italic.otf"

    const-string v41, "OpenDyslexic-BoldItalic.otf"

    const-string v42, "Ubuntu-Regular.ttf"

    const-string v43, "Ubuntu-Bold.ttf"

    const-string v44, "Ubuntu-Italic.ttf"

    const-string v45, "Ubuntu-BoldItalic.ttf"

    const-string v46, "Ubuntu-Medium.ttf"

    const-string v47, "Ubuntu-Light.ttf"

    const-string v48, "Texturina-Regular.otf"

    const-string v49, "Texturina-Bold.otf"

    const-string v50, "Texturina-Italic.otf"

    const-string v51, "Texturina-BoldItalic.otf"

    const-string v52, "Texturina-Medium.otf"

    const-string v53, "Texturina-SemiBold.otf"

    const-string v54, "Texturina-ExtraBold.otf"

    const-string v55, "Texturina-Black.otf"

    const-string v56, "Texturina-Light.otf"

    filled-new-array/range {v0 .. v56}, [Ljava/lang/String;

    move-result-object v0

    .line 216
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 217
    nop

    .line 218
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7e
    const/16 v4, 0x39

    if-ge v2, v4, :cond_b5

    .line 219
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "/system/fonts/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v6, v0, v2

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 220
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_b2

    .line 221
    if-lez v3, :cond_a9

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 222
    :cond_a9
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 223
    add-int/lit8 v3, v3, 0x1

    .line 218
    :cond_b2
    add-int/lit8 v2, v2, 0x1

    goto :goto_7e

    .line 226
    :cond_b5
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private invoke(Ljava/lang/String;[Ljava/lang/Object;I)I
    .registers 12

    .line 478
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaSetTop:Lcom/sun/jna/Function;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object v5, v2, v3

    invoke-virtual {v0, v2}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    .line 479
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaGetField:Lcom/sun/jna/Function;

    const/4 v2, 0x3

    new-array v6, v2, [Ljava/lang/Object;

    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v7, v6, v4

    const/16 v7, -0x2712

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v3

    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->cstring(Ljava/lang/String;)Lcom/sun/jna/Memory;

    move-result-object v7

    aput-object v7, v6, v1

    invoke-virtual {v0, v6}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    .line 480
    const/4 v0, 0x0

    :goto_2f
    array-length v6, p2

    if-ge v0, v6, :cond_3a

    aget-object v6, p2, v0

    invoke-direct {p0, v6}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->pushArg(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2f

    .line 481
    :cond_3a
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaPcall:Lcom/sun/jna/Function;

    const/4 v6, 0x4

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v7, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v7, v6, v4

    array-length p2, p2

    .line 482
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v6, v3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v6, v1

    aput-object v5, v6, v2

    .line 481
    invoke-virtual {v0, v6}, Lcom/sun/jna/Function;->invokeInt([Ljava/lang/Object;)I

    move-result p2

    .line 483
    if-nez p2, :cond_59

    .line 488
    return p2

    .line 484
    :cond_59
    const/4 p2, -0x1

    invoke-direct {p0, p2}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaString(I)Ljava/lang/String;

    move-result-object p2

    .line 485
    iget-object p3, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaSetTop:Lcom/sun/jna/Function;

    new-array v0, v1, [Ljava/lang/Object;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v1, v0, v4

    aput-object v5, v0, v3

    invoke-virtual {p3, v0}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    .line 486
    new-instance p3, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    goto :goto_89

    :goto_88
    throw p3

    :goto_89
    goto :goto_88
.end method

.method private luaString(I)Ljava/lang/String;
    .registers 11

    .line 493
    :try_start_0
    new-instance v0, Lcom/sun/jna/Memory;

    const-wide/16 v1, 0x4

    invoke-direct {v0, v1, v2}, Lcom/sun/jna/Memory;-><init>(J)V

    .line 494
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaTolstring:Lcom/sun/jna/Function;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x1

    aput-object p1, v2, v3

    const/4 p1, 0x2

    aput-object v0, v2, p1

    invoke-virtual {v1, v2}, Lcom/sun/jna/Function;->invokePointer([Ljava/lang/Object;)Lcom/sun/jna/Pointer;

    move-result-object v3

    .line 495
    if-nez v3, :cond_24

    const-string p1, "(nil)"

    return-object p1

    .line 496
    :cond_24
    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/sun/jna/Memory;->getInt(J)I

    move-result v8

    .line 497
    new-array p1, v8, [B

    .line 498
    if-lez v8, :cond_35

    const-wide/16 v4, 0x0

    const/4 v7, 0x0

    move-object v6, p1

    invoke-virtual/range {v3 .. v8}, Lcom/sun/jna/Pointer;->read(J[BII)V

    .line 499
    :cond_35
    new-instance v0, Ljava/lang/String;

    sget-object v1, Lde/telekom/epub/ui/activities/NativeEpubEngine;->UTF8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_3c
    .catchall {:try_start_0 .. :try_end_3c} :catchall_3d

    return-object v0

    .line 500
    :catchall_3d
    move-exception p1

    .line 501
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "(error reading lua string: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private openAsset(Ljava/lang/String;)Ljava/io/InputStream;
    .registers 6

    .line 548
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p1

    .line 549
    :catch_b
    move-exception v0

    .line 550
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "missing asset "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private pushArg(Ljava/lang/Object;)V
    .registers 12

    .line 462
    instance-of v0, p1, Ljava/lang/Integer;

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_15

    .line 463
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaPushInteger:Lcom/sun/jna/Function;

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v4, v1, v3

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    goto :goto_69

    .line 464
    :cond_15
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_31

    .line 465
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaPushBoolean:Lcom/sun/jna/Function;

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v4, v1, v3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    goto :goto_69

    .line 466
    :cond_31
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_6a

    .line 467
    check-cast p1, Ljava/lang/String;

    sget-object v0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->UTF8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 468
    new-instance v0, Lcom/sun/jna/Memory;

    array-length v4, p1

    add-int/2addr v4, v2

    int-to-long v4, v4

    invoke-direct {v0, v4, v5}, Lcom/sun/jna/Memory;-><init>(J)V

    .line 469
    const-wide/16 v5, 0x0

    const/4 v8, 0x0

    array-length v9, p1

    move-object v4, v0

    move-object v7, p1

    invoke-virtual/range {v4 .. v9}, Lcom/sun/jna/Memory;->write(J[BII)V

    .line 470
    array-length v4, p1

    int-to-long v4, v4

    invoke-virtual {v0, v4, v5, v3}, Lcom/sun/jna/Memory;->setByte(JB)V

    .line 471
    iget-object v4, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->luaPushLstring:Lcom/sun/jna/Function;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v6, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->L:Lcom/sun/jna/Pointer;

    aput-object v6, v5, v3

    aput-object v0, v5, v2

    array-length p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v5, v1

    invoke-virtual {v4, v5}, Lcom/sun/jna/Function;->invokeVoid([Ljava/lang/Object;)V

    .line 472
    nop

    .line 475
    :goto_69
    return-void

    .line 473
    :cond_6a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "unsupported arg: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static readBytesFromStream(Ljava/io/InputStream;)[B
    .registers 5

    .line 556
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 557
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 559
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_14

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    .line 560
    :cond_14
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 561
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1b} :catch_1c

    return-object p0

    .line 562
    :catch_1c
    move-exception p0

    .line 563
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    goto :goto_24

    :goto_23
    throw v0

    :goto_24
    goto :goto_23
.end method

.method private userFontList()Ljava/lang/String;
    .registers 5

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 55
    :try_start_5
    iget-object v1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->context:Landroid/content/Context;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/UserFonts;->list(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 56
    const/4 v2, 0x0

    :goto_c
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2b

    .line 57
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_1d

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 58
    :cond_1d
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/activities/UserFonts$Entry;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/UserFonts$Entry;->path:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_2c

    .line 56
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 62
    :cond_2b
    goto :goto_34

    .line 60
    :catchall_2c
    move-exception v1

    .line 61
    const-string v2, "TOLINO_NATIVE"

    const-string v3, "user font scan failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 63
    :goto_34
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public applySettings(Ljava/lang/String;IIIIIILjava/lang/String;)I
    .registers 23

    .line 313
    const/4 v9, 0x1

    const-string v10, "en-US"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    invoke-virtual/range {v0 .. v13}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->applySettings(Ljava/lang/String;IIIIIILjava/lang/String;ZLjava/lang/String;IIZ)I

    move-result v0

    return v0
.end method

.method public applySettings(Ljava/lang/String;IIIIIILjava/lang/String;ZLjava/lang/String;IIZ)I
    .registers 18

    .line 319
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->ensureUserFontsRegistered()V

    .line 320
    const/16 v0, 0xd

    new-array v0, v0, [Ljava/lang/Object;

    .line 321
    const-string v1, ""

    if-nez p1, :cond_d

    move-object v2, v1

    goto :goto_e

    :cond_d
    move-object v2, p1

    :goto_e
    const/4 v3, 0x0

    aput-object v2, v0, v3

    .line 322
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    .line 323
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v0, v3

    .line 324
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v0, v3

    .line 325
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x4

    aput-object v2, v0, v3

    .line 326
    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x5

    aput-object v2, v0, v3

    .line 327
    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x6

    aput-object v2, v0, v3

    const/4 v2, 0x7

    aput-object p8, v0, v2

    .line 328
    invoke-static {p9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x8

    aput-object v2, v0, v3

    if-nez p10, :cond_49

    goto :goto_4a

    :cond_49
    move-object v1, p10

    :goto_4a
    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 329
    invoke-static {p11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xa

    aput-object v1, v0, v2

    const/16 v1, 0xb

    invoke-static/range {p12 .. p12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    .line 330
    invoke-static/range {p13 .. p13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xc

    aput-object v1, v0, v2

    .line 320
    const-string v1, "tr_settings"

    move-object v2, p0

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callInt(Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public clearSelection()V
    .registers 4

    .line 447
    :try_start_0
    const-string v0, "tr_clear_selection"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callVoid(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    .line 450
    goto :goto_11

    .line 448
    :catchall_9
    move-exception v0

    .line 449
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "clear selection failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 451
    :goto_11
    return-void
.end method

.method public close()V
    .registers 4

    .line 455
    :try_start_0
    const-string v0, "tr_close"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callVoid(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    .line 458
    goto :goto_11

    .line 456
    :catchall_9
    move-exception v0

    .line 457
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "close failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 459
    :goto_11
    return-void
.end method

.method public getCoverImage()[B
    .registers 5

    .line 304
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "tr_cover"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-direct {p0, v1, v2}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callBytes(Ljava/lang/String;[Ljava/lang/Object;)[B

    move-result-object v1

    .line 305
    if-eqz v1, :cond_10

    array-length v2, v1
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_11

    if-lez v2, :cond_10

    move-object v0, v1

    :cond_10
    return-object v0

    .line 306
    :catchall_11
    move-exception v1

    .line 307
    const-string v2, "TOLINO_NATIVE"

    const-string v3, "cover image failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 308
    return-object v0
.end method

.method public getCurrentPage()I
    .registers 3

    .line 265
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "tr_current"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callInt(Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public getGamma()I
    .registers 4

    .line 287
    :try_start_0
    const-string v0, "tr_get_gamma"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callInt(Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v0
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    return v0

    .line 288
    :catchall_a
    move-exception v0

    .line 289
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "getGamma failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 290
    const/4 v0, -0x1

    return v0
.end method

.method public getPageCount()I
    .registers 3

    .line 261
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "tr_pages"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callInt(Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public getPerf()Ljava/lang/String;
    .registers 3

    .line 188
    :try_start_0
    const-string v0, "tr_perf"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callString(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    return-object v0

    .line 189
    :catchall_a
    move-exception v0

    .line 190
    const-string v0, "?"

    return-object v0
.end method

.method public getToc()Ljava/lang/String;
    .registers 3

    .line 335
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "tr_toc"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callString(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public goToPage(I)V
    .registers 4

    .line 269
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "tr_goto"

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callVoid(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 270
    return-void
.end method

.method public init(II)V
    .registers 7

    .line 158
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->initialized:Z

    if-eqz v0, :cond_5

    return-void

    .line 159
    :cond_5
    iput p1, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->width:I

    .line 160
    iput p2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->height:I

    .line 161
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p2

    const-string v0, "native-reader"

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 162
    new-instance p2, Ljava/io/File;

    const-string v0, "hyph"

    invoke-direct {p2, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 163
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 164
    :cond_26
    new-instance v0, Ljava/io/File;

    const-string v1, "epub.css"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "native-reader/epub.css"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->copyAssetIfMissing(Ljava/lang/String;Ljava/io/File;)V

    .line 165
    new-instance v0, Ljava/io/File;

    const-string v1, "html5.css"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "native-reader/html5.css"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->copyAssetIfMissing(Ljava/lang/String;Ljava/io/File;)V

    .line 166
    new-instance v0, Ljava/io/File;

    const-string v1, "languages.json"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "native-reader/hyph/languages.json"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->copyAssetIfMissing(Ljava/lang/String;Ljava/io/File;)V

    .line 167
    new-instance v0, Ljava/io/File;

    const-string v1, "English_US.pattern"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "native-reader/hyph/English_US.pattern"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->copyAssetIfMissing(Ljava/lang/String;Ljava/io/File;)V

    .line 168
    new-instance v0, Ljava/io/File;

    const-string v1, "English_GB.pattern"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "native-reader/hyph/English_GB.pattern"

    invoke-direct {p0, v1, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->copyAssetIfMissing(Ljava/lang/String;Ljava/io/File;)V

    .line 169
    new-instance v0, Ljava/io/File;

    const-string v1, "German.pattern"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p2, "native-reader/hyph/German.pattern"

    invoke-direct {p0, p2, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->copyAssetIfMissing(Ljava/lang/String;Ljava/io/File;)V

    .line 171
    new-instance p2, Ljava/io/File;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "native-reader-cache"

    invoke-direct {p2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 172
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_84

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 174
    :cond_84
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->fontList()Ljava/lang/String;

    move-result-object v0

    .line 175
    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->context:Landroid/content/Context;

    .line 176
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 177
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    aput-object p1, v1, v2

    .line 178
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    const/4 p1, 0x3

    aput-object v0, v1, p1

    .line 175
    const-string p1, "tr_init"

    invoke-direct {p0, p1, v1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callInt(Ljava/lang/String;[Ljava/lang/Object;)I

    move-result p1

    .line 181
    iput-boolean v2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->initialized:Z

    .line 182
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "tr_init fonts="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " libdir="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->context:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p2

    iget-object p2, p2, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TOLINO_NATIVE"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->ensureUserFontsRegistered()V

    .line 184
    return-void
.end method

.method public openBook(Ljava/lang/String;II)I
    .registers 16

    .line 230
    const-string v4, "Droid Serif"

    const/16 v5, 0x1f

    const/16 v6, 0x64

    const/16 v7, 0x18

    const/16 v8, 0xc

    const/16 v9, 0x18

    const/16 v10, 0xc

    const-string v11, "none"

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v11}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->openBook(Ljava/lang/String;IILjava/lang/String;IIIIIILjava/lang/String;)I

    move-result p1

    return p1
.end method

.method public openBook(Ljava/lang/String;IILjava/lang/String;IIIIIILjava/lang/String;)I
    .registers 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move-object/from16 v11, p11

    .line 235
    const/4 v12, 0x1

    const-string v13, "en-US"

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1

    invoke-virtual/range {v0 .. v16}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->openBook(Ljava/lang/String;IILjava/lang/String;IIIIIILjava/lang/String;ZLjava/lang/String;IIZ)I

    move-result v0

    return v0
.end method

.method public openBook(Ljava/lang/String;IILjava/lang/String;IIIIIILjava/lang/String;ZLjava/lang/String;IIZ)I
    .registers 27

    .line 242
    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object v4, p4

    move-object/from16 v5, p11

    move-object/from16 v6, p13

    iput v2, v0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->width:I

    .line 243
    iput v3, v0, Lde/telekom/epub/ui/activities/NativeEpubEngine;->height:I

    .line 244
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->ensureUserFontsRegistered()V

    .line 245
    const/16 v7, 0x10

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v1, v7, v8

    .line 246
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x1

    aput-object v8, v7, v9

    const/4 v8, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v8

    const/4 v8, 0x3

    aput-object v4, v7, v8

    .line 247
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x4

    aput-object v8, v7, v9

    const/4 v8, 0x5

    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v8

    .line 248
    invoke-static/range {p7 .. p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x6

    aput-object v8, v7, v9

    const/4 v8, 0x7

    invoke-static/range {p8 .. p8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v8

    const/16 v8, 0x8

    invoke-static/range {p9 .. p9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v8

    const/16 v8, 0x9

    invoke-static/range {p10 .. p10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v8

    const/16 v8, 0xa

    aput-object v5, v7, v8

    .line 249
    invoke-static/range {p12 .. p12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v9, 0xb

    aput-object v8, v7, v9

    if-nez v6, :cond_65

    const-string v8, ""

    goto :goto_66

    :cond_65
    move-object v8, v6

    :goto_66
    const/16 v9, 0xc

    aput-object v8, v7, v9

    .line 250
    invoke-static/range {p14 .. p14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v9, 0xd

    aput-object v8, v7, v9

    const/16 v8, 0xe

    invoke-static/range {p15 .. p15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v8

    .line 251
    invoke-static/range {p16 .. p16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v9, 0xf

    aput-object v8, v7, v9

    .line 245
    const-string v8, "tr_open"

    invoke-direct {p0, v8, v7}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callInt(Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v7

    .line 253
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "opened "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " pages="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v8, " size="

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " face="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " sizePx="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move v2, p5

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " line="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, p6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " align="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " hyph="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, p12

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " indent="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, p14

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " para="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, p15

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " embedded="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move/from16 v2, p16

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TOLINO_NATIVE"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 257
    return v7
.end method

.method public renderPage(I)[B
    .registers 4

    .line 273
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "tr_render"

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callBytes(Ljava/lang/String;[Ljava/lang/Object;)[B

    move-result-object p1

    return-object p1
.end method

.method public search(Ljava/lang/String;ZI)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ZI)",
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/NativeEpubEngine$SearchHit;",
            ">;"
        }
    .end annotation

    .line 427
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 428
    if-eqz p1, :cond_75

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_75

    .line 429
    :cond_e
    const/4 v1, 0x1

    if-ge p3, v1, :cond_12

    const/4 p3, 0x1

    .line 430
    :cond_12
    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    .line 431
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v3, v1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v3, p2

    .line 430
    const-string p1, "tr_search"

    invoke-direct {p0, p1, v3}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callString(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 432
    if-eqz p1, :cond_74

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_34

    goto :goto_74

    .line 433
    :cond_34
    const-string p3, "\n"

    invoke-virtual {p1, p3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 434
    const/4 p3, 0x0

    :goto_3b
    array-length v3, p1

    if-ge p3, v3, :cond_73

    .line 435
    aget-object v3, p1, p3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_47

    goto :goto_70

    .line 436
    :cond_47
    aget-object v3, p1, p3

    const-string v5, "\t"

    const/4 v6, 0x4

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 437
    array-length v5, v3

    if-ge v5, v6, :cond_54

    goto :goto_70

    .line 438
    :cond_54
    nop

    .line 439
    :try_start_55
    aget-object v5, v3, v4

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_5f
    .catchall {:try_start_55 .. :try_end_5f} :catchall_60

    goto :goto_62

    :catchall_60
    move-exception v5

    const/4 v5, 0x0

    .line 440
    :goto_62
    new-instance v6, Lde/telekom/epub/ui/activities/NativeEpubEngine$SearchHit;

    aget-object v7, v3, v1

    aget-object v8, v3, p2

    aget-object v3, v3, v2

    invoke-direct {v6, v5, v7, v8, v3}, Lde/telekom/epub/ui/activities/NativeEpubEngine$SearchHit;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 434
    :goto_70
    add-int/lit8 p3, p3, 0x1

    goto :goto_3b

    .line 442
    :cond_73
    return-object v0

    .line 432
    :cond_74
    :goto_74
    return-object v0

    .line 428
    :cond_75
    :goto_75
    return-object v0
.end method

.method public selectRange(IIII)Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;
    .registers 14

    .line 404
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/Object;

    .line 405
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    .line 406
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p3, 0x2

    aput-object p1, v1, p3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p4, 0x3

    aput-object p1, v1, p4

    .line 404
    const-string p1, "tr_select"

    invoke-direct {p0, p1, v1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callString(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 407
    const/4 v1, 0x0

    if-eqz p1, :cond_b8

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_30

    goto/16 :goto_b8

    .line 408
    :cond_30
    const-string v3, "\n"

    invoke-virtual {p1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 409
    array-length v3, p1

    if-nez v3, :cond_3a

    return-object v1

    .line 410
    :cond_3a
    aget-object v3, p1, v2

    const-string v4, "\t"

    invoke-virtual {v3, v4, p4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 411
    array-length v5, v3

    if-lt v5, p4, :cond_b7

    aget-object v5, v3, v2

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4e

    goto :goto_b7

    .line 412
    :cond_4e
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 413
    const/4 v5, 0x1

    :goto_54
    array-length v6, p1

    if-ge v5, v6, :cond_a7

    .line 414
    aget-object v6, p1, v5

    const/4 v7, 0x5

    invoke-virtual {v6, v4, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    .line 415
    array-length v8, v6

    if-lt v8, v7, :cond_a4

    const-string v7, "B"

    aget-object v8, v6, v2

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6c

    goto :goto_a4

    .line 417
    :cond_6c
    :try_start_6c
    new-array v7, v0, [I

    aget-object v8, v6, p2

    .line 418
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    aput v8, v7, v2

    aget-object v8, v6, p3

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    aput v8, v7, p2

    aget-object v8, v6, p4

    .line 419
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    aput v8, v7, p3

    aget-object v6, v6, v0

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    aput v6, v7, p4

    .line 417
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_a1
    .catchall {:try_start_6c .. :try_end_a1} :catchall_a2

    goto :goto_a3

    .line 420
    :catchall_a2
    move-exception v6

    :goto_a3
    nop

    .line 413
    :cond_a4
    :goto_a4
    add-int/lit8 v5, v5, 0x1

    goto :goto_54

    .line 422
    :cond_a7
    new-instance p1, Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;

    aget-object p4, v3, v2

    aget-object p2, v3, p2

    aget-object p3, v3, p3

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p1, p4, p2, p3, v0}, Lde/telekom/epub/ui/activities/NativeEpubEngine$Selection;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-object p1

    .line 411
    :cond_b7
    :goto_b7
    return-object v1

    .line 407
    :cond_b8
    :goto_b8
    return-object v1
.end method

.method public setBatteryState(I)V
    .registers 5

    .line 296
    :try_start_0
    const-string v0, "tr_battery"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-direct {p0, v0, v1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callVoid(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_10

    .line 299
    goto :goto_18

    .line 297
    :catchall_10
    move-exception p1

    .line 298
    const-string v0, "TOLINO_NATIVE"

    const-string v1, "battery state failed"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 300
    :goto_18
    return-void
.end method

.method public setGamma(I)Z
    .registers 6

    .line 278
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "tr_set_gamma"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v0

    invoke-direct {p0, v1, v3}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callInt(Ljava/lang/String;[Ljava/lang/Object;)I

    move-result p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_14

    if-eqz p1, :cond_13

    const/4 v0, 0x1

    :cond_13
    return v0

    .line 279
    :catchall_14
    move-exception p1

    .line 280
    const-string v1, "TOLINO_NATIVE"

    const-string v2, "setGamma failed"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 281
    return v0
.end method

.method public wordAt(II)Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;
    .registers 16

    .line 387
    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const-string p1, "tr_word_at"

    invoke-direct {p0, p1, v1}, Lde/telekom/epub/ui/activities/NativeEpubEngine;->callString(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 388
    const/4 v1, 0x0

    if-eqz p1, :cond_88

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_21

    goto :goto_88

    .line 389
    :cond_21
    const-string v3, "\t"

    const/4 v4, 0x7

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    .line 390
    array-length v5, v3

    if-lt v5, v4, :cond_87

    aget-object v4, v3, v2

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_34

    goto :goto_87

    .line 392
    :cond_34
    :try_start_34
    new-instance v4, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;

    aget-object v6, v3, v2

    aget-object p2, v3, p2

    .line 393
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    aget-object p2, v3, v0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    const/4 p2, 0x3

    aget-object p2, v3, p2

    .line 394
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    const/4 p2, 0x4

    aget-object p2, v3, p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    const/4 p2, 0x5

    aget-object v11, v3, p2

    const/4 p2, 0x6

    aget-object v12, v3, p2

    move-object v5, v4

    invoke-direct/range {v5 .. v12}, Lde/telekom/epub/ui/activities/NativeEpubEngine$WordBox;-><init>(Ljava/lang/String;IIIILjava/lang/String;Ljava/lang/String;)V
    :try_end_6c
    .catchall {:try_start_34 .. :try_end_6c} :catchall_6d

    .line 392
    return-object v4

    .line 396
    :catchall_6d
    move-exception p2

    .line 397
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad wordAt result: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TOLINO_NATIVE"

    invoke-static {v0, p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 398
    return-object v1

    .line 390
    :cond_87
    :goto_87
    return-object v1

    .line 388
    :cond_88
    :goto_88
    return-object v1
.end method
