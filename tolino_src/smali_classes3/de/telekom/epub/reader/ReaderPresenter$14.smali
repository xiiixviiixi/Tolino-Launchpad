.class Lde/telekom/epub/reader/ReaderPresenter$14;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->getFinishedReadingDialog(Landroid/content/Context;J)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderPresenter;

.field final synthetic val$pkDeliverable:J


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderPresenter;J)V
    .locals 0

    .line 1014
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$14;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    iput-wide p2, p0, Lde/telekom/epub/reader/ReaderPresenter$14;->val$pkDeliverable:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1017
    iget-wide v0, p0, Lde/telekom/epub/reader/ReaderPresenter$14;->val$pkDeliverable:J

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getDeliverable(J)Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object p2

    invoke-static {p2}, Lde/telekom/epub/business/DataFacade;->addDeliverableToCollectionFinishedReadings(Lde/telekom/epub/business/beans/BeanDeliverable;)Z

    .line 1018
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1019
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$14;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderPresenter;->access$100(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/reader/IContentLayerHandler;->endActivity()V

    return-void
.end method
