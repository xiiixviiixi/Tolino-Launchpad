.class public Lde/telekom/epub/ui/activities/AddLocalFilesActivity;
.super Lde/telekom/epub/reader/ReaderOpeningActivity;
.source "AddLocalFilesActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FoundFilesContentAdapter;,
        Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;,
        Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;,
        Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;,
        Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private addFilesCallBean:Lde/telekom/epub/business/CommandCallBean;

.field private addFilesProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

.field private backButtonListener:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;

.field private titleView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 551
    const-class v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;-><init>()V

    const/4 v0, 0x0

    .line 555
    iput-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->backButtonListener:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;

    .line 556
    iput-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->titleView:Landroid/widget/TextView;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->hideAddFilesProgressDialog()V

    return-void
.end method

.method static synthetic access$100(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/business/CommandCallBean;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->addFilesCallBean:Lde/telekom/epub/business/CommandCallBean;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->backButtonListener:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;

    return-object p0
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->deleteFiles(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$200(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->finishActivity()V

    return-void
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->addFilesProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    return-object p0
.end method

.method static synthetic access$302(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)Lde/telekom/epub/ui/dialog/TelekomProgressDialog;
    .locals 0

    .line 57
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->addFilesProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    return-object p1
.end method

.method static synthetic access$500(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)Landroid/widget/TextView;
    .locals 0

    .line 57
    iget-object p0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->titleView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->showDeleteOrImportScreen(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$800()Ljava/lang/String;
    .locals 1

    .line 57
    sget-object v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->addFiles(Ljava/util/List;)V

    return-void
.end method

.method private addFiles(Ljava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v3, "addFiles(%s)"

    .line 560
    invoke-static {v3, v1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 561
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 562
    new-instance v3, Landroid/content/Intent;

    const-string v4, "de.telekom.epub.intent.BROADCAST_ACTION_KILL_READER"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 563
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->sendBroadcast(Landroid/content/Intent;)V

    .line 566
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v0, :cond_0

    const v0, 0x7f0e007f

    .line 568
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v2, 0x7f0e007d

    .line 569
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    move-object v6, v0

    move-object v7, v2

    goto :goto_0

    :cond_0
    const v4, 0x7f0e007e

    .line 571
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f0e007c

    new-array v0, v0, [Ljava/lang/Object;

    .line 573
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    .line 572
    invoke-virtual {p0, v5, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    move-object v7, v2

    move-object v6, v4

    :goto_0
    const/4 v8, 0x0

    const/4 v9, 0x1

    .line 575
    new-instance v10, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;

    invoke-direct {v10, p0, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddFilesDialogCancelListener;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;)V

    const/4 v11, 0x0

    move-object v5, p0

    invoke-static/range {v5 .. v11}, Lde/telekom/epub/ui/dialog/DialogFactory;->createCustomProgressDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLandroid/content/DialogInterface$OnCancelListener;Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/app/Dialog;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->addFilesProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    .line 577
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->useProgressOnEachItemStepSize()V

    .line 578
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 579
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->addFilesProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->show()V

    .line 582
    :cond_1
    new-instance v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;)V

    invoke-static {v0, p1}, Lde/telekom/epub/business/ContentFacade;->addAllLocalFiles(Lde/telekom/epub/business/listener/BusinessBaseProgressListener;Ljava/util/List;)Lde/telekom/epub/business/CommandCallBean;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->addFilesCallBean:Lde/telekom/epub/business/CommandCallBean;

    return-void
.end method

.method private deleteFiles(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 592
    new-instance v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 617
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private filterExternalSdcardFiles(Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 622
    invoke-static {}, Lde/telekom/epub/utils/SDCardChecker;->isExternalMemoryInSlot()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 623
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 624
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 625
    invoke-static {v2}, Lde/telekom/epub/utils/SDCardChecker;->isOnInternalSdcard(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 626
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 629
    :cond_1
    invoke-interface {p1, v0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    :cond_2
    return-object p1
.end method

.method private finishActivity()V
    .locals 1

    const/4 v0, 0x0

    .line 636
    sput-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->connectedToPC:Z

    .line 637
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->finish()V

    return-void
.end method

.method private hideAddFilesProgressDialog()V
    .locals 1

    .line 651
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->addFilesProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    if-eqz v0, :cond_0

    .line 652
    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private scanSdAndShowFileList(Z)V
    .locals 7

    .line 736
    new-instance v0, Landroid/content/Intent;

    const-string v1, "de.telekom.epub.intent.BROADCAST_ACTION_KILL_READER"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 737
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->sendBroadcast(Landroid/content/Intent;)V

    const v0, 0x7f0e0080

    .line 739
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    .line 738
    invoke-virtual/range {v1 .. v6}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    .line 740
    new-instance v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$FindAllLocalFilesListener;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Z)V

    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->findAllLocalFiles(Lde/telekom/epub/business/listener/BusinessBaseListener;)Lde/telekom/epub/business/CommandCallBean;

    return-void
.end method

.method private showDeleteOrImportScreen(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 750
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->filterExternalSdcardFiles(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 751
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 752
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->finishActivity()V

    return-void

    :cond_0
    const v0, 0x7f080076

    .line 755
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->rootView:Landroid/view/View;

    .line 756
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->rootView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0800b9

    .line 757
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->titleView:Landroid/widget/TextView;

    .line 758
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0e01b6

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 760
    new-instance v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Z)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->backButtonListener:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;

    const v0, 0x7f0800ba

    .line 761
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 762
    iget-object v2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->backButtonListener:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$BackButtonClickListener;

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f060108

    .line 763
    invoke-static {p0, v0, v2}, Lde/telekom/epub/utils/Utils;->extendTouchArea(Landroid/content/Context;Landroid/view/View;I)V

    const v0, 0x7f08007b

    .line 765
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    const v2, 0x7f080079

    .line 766
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    const v3, 0x7f08007d

    .line 767
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 772
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    .line 774
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0e007a

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 776
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0e0074

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 778
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0e0076

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    .line 781
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0e0079

    new-array v5, v5, [Ljava/lang/Object;

    .line 782
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v5, v1

    .line 781
    invoke-virtual {v6, v7, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 783
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f0e0073

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 785
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0e0075

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 788
    :goto_0
    invoke-virtual {v0, v4}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 789
    invoke-virtual {v2, v5}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 790
    invoke-virtual {v3, v6}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f08007c

    .line 792
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$2;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V

    .line 793
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f080078

    .line 827
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 828
    new-instance v2, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$3;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$3;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f08007a

    .line 837
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 838
    new-instance v2, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$4;

    invoke-direct {v2, p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$4;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;Ljava/util/List;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f080077

    .line 847
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f080076

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 663
    invoke-super {p0, p1}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0028

    .line 664
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->setContentView(I)V

    .line 665
    invoke-static {}, Lde/telekom/epub/application/Globals;->lockFileSystemEvents()V

    .line 667
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "ACTION_IMPORT_OFFER_DELETION_OPTION"

    .line 668
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 673
    :goto_0
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->scanSdAndShowFileList(Z)V

    return-void
.end method

.method protected onDataChanged()V
    .locals 1

    .line 682
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 683
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->finishActivity()V

    .line 685
    :cond_0
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onDataChanged()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 691
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->addFilesProgressDialog:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TelekomProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 692
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->hideAddFilesProgressDialog()V

    .line 694
    :cond_0
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 700
    invoke-super {p0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->onPause()V

    const/4 v0, 0x1

    .line 701
    invoke-static {v0}, Lde/telekom/epub/application/Globals;->isHotelMode(Z)Z

    move-result v0

    if-nez v0, :cond_0

    .line 702
    invoke-static {}, Lde/telekom/epub/application/Globals;->unlockFileSystemEvents()V

    :cond_0
    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method
