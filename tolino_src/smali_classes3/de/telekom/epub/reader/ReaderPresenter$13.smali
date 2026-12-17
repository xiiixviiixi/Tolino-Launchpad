.class Lde/telekom/epub/reader/ReaderPresenter$13;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/ReaderPresenter$OnFinishedCleanup;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->handleFinish()V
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

    .line 998
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$13;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cleanupDone()V
    .locals 1

    .line 1001
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$13;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$100(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/reader/IContentLayerHandler;->endActivity()V

    return-void
.end method
