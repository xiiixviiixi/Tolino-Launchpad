.class Lde/telekom/epub/reader/ReaderPresenter$7;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->getDogearHandler()Lde/telekom/epub/reader/renderingengine/IRenderingEngine$DogearHandler;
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

    .line 563
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$7;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dogearAdd(Lde/telekom/epub/reader/model/Dogear;)V
    .locals 2

    .line 571
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$7;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$900(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/reader/model/DocumentInfo;->getPkDeliverable()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lde/telekom/epub/utils/DogearUtil;->saveDogear(Lde/telekom/epub/reader/model/Dogear;J)V

    return-void
.end method

.method public dogearDeletion(Ljava/lang/String;)V
    .locals 3

    .line 566
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderPresenter$7;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderPresenter;->access$000(Lde/telekom/epub/reader/ReaderPresenter;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/reader/ReaderPresenter$7;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {v1}, Lde/telekom/epub/reader/ReaderPresenter;->access$900(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/model/DocumentInfo;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/reader/model/DocumentInfo;->getPkDeliverable()J

    move-result-wide v1

    invoke-static {v0, p1, v1, v2}, Lde/telekom/epub/utils/DogearUtil;->deleteDogear(Landroid/content/Context;Ljava/lang/String;J)V

    return-void
.end method
