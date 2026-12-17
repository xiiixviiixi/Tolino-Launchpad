.class Lde/telekom/epub/skoti/library/SkotiPresenter$3;
.super Ljava/lang/Object;
.source "SkotiPresenter.java"

# interfaces
.implements Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/skoti/library/SkotiPresenter;->openBook(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method constructor <init>(Lde/telekom/epub/skoti/library/SkotiPresenter;Lde/telekom/epub/business/beans/BeanDeliverable;Landroid/app/Activity;)V
    .locals 0

    .line 299
    iput-object p1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$3;->this$0:Lde/telekom/epub/skoti/library/SkotiPresenter;

    iput-object p2, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$3;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    iput-object p3, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$3;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAcquire(Landroid/content/Intent;)V
    .locals 3

    .line 302
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$3;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    sget-object v2, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->activate(Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/application/Globals$ReaderEngines;)V

    .line 303
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$3;->val$deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getSkotiStableBookId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/skoti/registration/OpenSkotiHandler;->parallelReadingPrevention(Ljava/lang/String;)V

    .line 304
    iget-object v0, p0, Lde/telekom/epub/skoti/library/SkotiPresenter$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onNotifyCustomer(Landroid/app/Dialog;)V
    .locals 0

    .line 309
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method
