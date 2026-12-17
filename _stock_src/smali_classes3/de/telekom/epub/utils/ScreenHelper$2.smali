.class final Lde/telekom/epub/utils/ScreenHelper$2;
.super Ljava/lang/Object;
.source "ScreenHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/utils/ScreenHelper;->fullRefreshDelay(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 298
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const/4 v0, 0x0

    .line 301
    invoke-static {v0}, Lde/telekom/epub/utils/ScreenHelper;->fullRefresh(Z)V

    return-void
.end method
