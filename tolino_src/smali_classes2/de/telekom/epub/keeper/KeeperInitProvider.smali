.class public Lde/telekom/epub/keeper/KeeperInitProvider;
.super Landroid/content/ContentProvider;
.source "KeeperInitProvider.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 4

    .line 38
    const/4 p1, 0x0

    return p1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    .line 28
    const/4 p1, 0x0

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 3

    .line 33
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()Z
    .registers 2

    .line 13
    :try_start_0
    invoke-virtual {p0}, Lde/telekom/epub/keeper/KeeperInitProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 14
    invoke-virtual {p0}, Lde/telekom/epub/keeper/KeeperInitProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/keeper/AppDataKeeper;->start(Landroid/content/Context;)V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    .line 17
    :cond_d
    goto :goto_f

    .line 16
    :catchall_e
    move-exception v0

    .line 18
    :goto_f
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 6

    .line 23
    const/4 p1, 0x0

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    .line 43
    const/4 p1, 0x0

    return p1
.end method
