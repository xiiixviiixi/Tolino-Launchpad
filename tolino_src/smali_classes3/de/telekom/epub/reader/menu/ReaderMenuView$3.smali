.class Lde/telekom/epub/reader/menu/ReaderMenuView$3;
.super Ljava/lang/Object;
.source "ReaderMenuView.java"

# interfaces
.implements Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/menu/ReaderMenuView;->updateInBookMenuCoverAsync()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

.field final synthetic val$coverUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Ljava/lang/String;)V
    .locals 0

    .line 420
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$3;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    iput-object p2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$3;->val$coverUrl:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onImageLoaded()V
    .locals 2

    .line 423
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lde/telekom/epub/reader/menu/ReaderMenuView$3$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/menu/ReaderMenuView$3$1;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView$3;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onImageLoadingFailed()V
    .locals 0

    return-void
.end method
