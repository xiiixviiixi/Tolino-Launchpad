.class Lde/telekom/epub/reader/ReaderPresenter$16;
.super Landroid/content/BroadcastReceiver;
.source "ReaderPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->registerToggleLightReceiver()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderPresenter;)V
    .locals 0

    .line 1045
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$16;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    const-string v0, "FL_STATE"

    .line 1048
    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1049
    invoke-static {}, Lde/telekom/epub/utils/ScreenHelper;->leavePreloading()Z

    .line 1050
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "ON"

    .line 1051
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    .line 1052
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$16;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {v0, p1, p2}, Lde/telekom/epub/reader/ReaderPresenter;->showLightToggleToast(Landroid/content/Context;Z)V

    :cond_0
    return-void
.end method
