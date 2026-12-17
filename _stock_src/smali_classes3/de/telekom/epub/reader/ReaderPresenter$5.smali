.class Lde/telekom/epub/reader/ReaderPresenter$5;
.super Landroid/content/BroadcastReceiver;
.source "ReaderPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->handleOnResume()V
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

    .line 436
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$5;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 439
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$5;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-virtual {p1}, Lde/telekom/epub/reader/ReaderPresenter;->handleFinish()V

    return-void
.end method
