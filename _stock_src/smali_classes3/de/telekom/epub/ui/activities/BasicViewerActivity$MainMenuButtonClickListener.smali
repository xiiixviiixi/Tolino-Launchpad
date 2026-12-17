.class Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MainMenuButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 530
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 530
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method

.method private handleBookmarkButtonClick()V
    .locals 16

    move-object/from16 v0, p0

    .line 533
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-nez v1, :cond_0

    return-void

    .line 536
    :cond_0
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 537
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 538
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 539
    iget-object v3, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    if-eqz v3, :cond_1

    .line 540
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerDogears;->getDogears()Ljava/util/List;

    move-result-object v1

    :cond_1
    move-object v6, v1

    .line 542
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    if-eqz v1, :cond_2

    .line 543
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->documentControl:Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;

    invoke-virtual {v1}, Lde/telekom/epub/ui/controller/ControllerEpubViewerDocument;->getAllHighlights()Ljava/util/List;

    move-result-object v2

    goto :goto_0

    .line 544
    :cond_2
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v1, :cond_3

    .line 545
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v1}, Lde/telekom/epub/business/DataFacade;->getCommentsByDeliverable(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;

    move-result-object v2

    :cond_3
    :goto_0
    move-object v7, v2

    .line 548
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result v1

    sget v2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_EPUB:I

    if-ne v1, v2, :cond_4

    const v1, 0x7f0e05e2

    goto :goto_1

    :cond_4
    const v1, 0x7f0e05e3

    .line 554
    :goto_1
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-eqz v2, :cond_5

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 556
    iget-object v2, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/Button;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_2

    .line 558
    :cond_5
    iget-object v2, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v2, v14}, Landroid/widget/Button;->setEnabled(Z)V

    .line 559
    iget-object v2, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v2, v13}, Landroid/widget/Button;->setVisibility(I)V

    .line 561
    :goto_2
    iget-object v2, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 562
    new-instance v9, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;

    iget-object v2, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v3, 0x0

    invoke-direct {v9, v2, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    .line 563
    iget-object v2, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f09002a

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    .line 564
    iget-object v15, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v12, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    iget-object v4, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v4}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v5

    iget-object v10, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v11, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListElementClickListener;

    invoke-direct {v11, v10, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListElementClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    move-object v3, v12

    move-object v8, v9

    move-object v13, v12

    move v12, v2

    invoke-direct/range {v3 .. v12}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;-><init>(Landroid/content/Context;Landroid/view/LayoutInflater;Ljava/util/List;Ljava/util/List;Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnDeleteBookmarkListener;Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnChangeBookmarkListener;Lde/telekom/epub/ui/adapter/BookmarkListAdapter$BookmarkListController;Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnBookmarkItemClickListener;I)V

    invoke-static {v15, v13}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$002(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/adapter/BookmarkListAdapter;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    .line 567
    iget-object v3, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v3

    invoke-virtual {v3, v1}, Lde/telekom/epub/ui/views/PagingView;->setEmptyViewText(Ljava/lang/String;)V

    .line 568
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v1

    iget-object v3, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Lde/telekom/epub/ui/views/PagingView;->setListAdapter(Landroid/widget/ListAdapter;I)V

    .line 569
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x7f0e05e5

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    .line 570
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v1, v14}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleStatusbarIsShowing(Z)V

    .line 571
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->contentListArea:Landroid/widget/RelativeLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 572
    iget-object v1, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getControlledView()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v2

    invoke-static {v1, v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1202(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    .line 573
    invoke-static {}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;

    move-result-object v1

    iget-object v2, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/PagingView;->getPageButtonViewListener()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    return-void
.end method

.method private handleTextReflowButtonClick()V
    .locals 8

    .line 580
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getReaderType()I

    move-result v0

    .line 581
    sget v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_PDF:I

    if-ne v0, v1, :cond_2

    .line 582
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Document;->isOpen()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 585
    :cond_0
    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const v1, 0x7f0e061b

    .line 586
    invoke-virtual {v2, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 585
    invoke-virtual/range {v2 .. v7}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showProgressDialog(ZZLde/telekom/epub/business/beans/BeanDeliverable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    .line 589
    :cond_2
    :goto_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v2, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;I)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Void;

    .line 670
    invoke-virtual {v2, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v0

    .line 589
    invoke-static {v1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1302(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/os/AsyncTask;)Landroid/os/AsyncTask;

    return-void
.end method


# virtual methods
.method public synthetic lambda$onClick$0$BasicViewerActivity$MainMenuButtonClickListener(Landroid/view/View;)V
    .locals 0

    .line 732
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method

.method public synthetic lambda$onClick$1$BasicViewerActivity$MainMenuButtonClickListener(Landroid/view/View;)V
    .locals 2

    .line 734
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 735
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-class v1, Lde/telekom/epub/ui/activities/menu/FeedbackActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "inBookMenu"

    const/4 v1, 0x1

    .line 736
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 737
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/business/types/DocumentType;->epub:Lde/telekom/epub/business/types/DocumentType;

    if-ne v0, v1, :cond_1

    .line 738
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationChapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationChapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationChapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 739
    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    const-string v1, "inBookMenuCurrentChapter"

    .line 740
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 742
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public synthetic lambda$onClick$2$BasicViewerActivity$MainMenuButtonClickListener()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 749
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 676
    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 677
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void

    .line 680
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    .line 682
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1500(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 683
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->makeMenuInvisible()V

    .line 684
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->handleTOCButtonClick()V

    goto/16 :goto_0

    .line 685
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 686
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->makeMenuInvisible()V

    .line 687
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->handleBookmarkButtonClick()V

    goto/16 :goto_0

    .line 688
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p1, v0, :cond_4

    .line 689
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->rotationDialog:Lde/telekom/epub/ui/dialog/RotationDialog;

    if-nez p1, :cond_3

    .line 691
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v0, Lde/telekom/epub/ui/dialog/RotationDialog;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v3, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$2;

    invoke-direct {v3, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$2;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;)V

    invoke-direct {v0, v2, v3}, Lde/telekom/epub/ui/dialog/RotationDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/dialog/RotationDialog$RotationChangeListener;)V

    iput-object v0, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->rotationDialog:Lde/telekom/epub/ui/dialog/RotationDialog;

    .line 706
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    .line 707
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->makeMenuInvisible()V

    .line 708
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->rotationDialog:Lde/telekom/epub/ui/dialog/RotationDialog;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1800(Lde/telekom/epub/ui/activities/BasicViewerActivity;)I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/RotationDialog;->setCurrentSelectedOrientation(I)V

    .line 709
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->rotationDialog:Lde/telekom/epub/ui/dialog/RotationDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/RotationDialog;->show()V

    goto/16 :goto_0

    .line 710
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_5

    .line 711
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$1900(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    .line 712
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showFontDialog()V

    goto/16 :goto_0

    .line 713
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_6

    .line 714
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setSelected(Z)V

    .line 715
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->makeMenuInvisible()V

    .line 716
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showInBookLightDialog()V

    goto/16 :goto_0

    .line 717
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2100(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_7

    .line 718
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->makeMenuInvisible()V

    .line 719
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->controllerSearch:Lde/telekom/epub/search/ControllerSearch;

    invoke-virtual {p1}, Lde/telekom/epub/search/ControllerSearch;->startSearchMode()V

    goto/16 :goto_0

    .line 720
    :cond_7
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2200(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-ne p1, v0, :cond_8

    .line 721
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->handleTextReflowButtonClick()V

    goto/16 :goto_0

    .line 722
    :cond_8
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->mainMenuButtonBuyExtract:Landroid/widget/Button;

    if-ne p1, v0, :cond_9

    .line 723
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_b

    .line 724
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getExtractPurchaseUrl(J)Ljava/lang/String;

    move-result-object p1

    .line 725
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    .line 726
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    goto :goto_0

    .line 728
    :cond_9
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_a

    .line 730
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2400(Lde/telekom/epub/ui/activities/BasicViewerActivity;I)V

    .line 732
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2500(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->getCloseButton()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$MainMenuButtonClickListener$OnqXKkRiHdkzPshblN6PgdCBhKo;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$MainMenuButtonClickListener$OnqXKkRiHdkzPshblN6PgdCBhKo;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 733
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2500(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/FeedbackLayerInfoDialog;->getNextButton()Landroid/widget/TextView;

    move-result-object p1

    new-instance v0, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$MainMenuButtonClickListener$r8T1cJGO9dA8PG5HGz6T7dYwCEI;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$MainMenuButtonClickListener$r8T1cJGO9dA8PG5HGz6T7dYwCEI;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 745
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->makeMenuInvisible()V

    goto :goto_0

    .line 746
    :cond_a
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2600(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_b

    .line 747
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/BaseActivity;->startDeliverableUpload(Landroid/app/Activity;Lde/telekom/epub/business/beans/BeanDeliverable;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object p1

    .line 748
    invoke-static {}, Lio/reactivex/rxjava3/internal/functions/Functions;->emptyConsumer()Lio/reactivex/rxjava3/functions/Consumer;

    move-result-object v0

    sget-object v1, Lio/reactivex/rxjava3/internal/functions/Functions;->ON_ERROR_MISSING:Lio/reactivex/rxjava3/functions/Consumer;

    new-instance v2, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$MainMenuButtonClickListener$tqVWh1xf6MwDxohDkiMfY2mVXJ0;

    invoke-direct {v2, p0}, Lde/telekom/epub/ui/activities/-$$Lambda$BasicViewerActivity$MainMenuButtonClickListener$tqVWh1xf6MwDxohDkiMfY2mVXJ0;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;)V

    invoke-virtual {p1, v0, v1, v2}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Action;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object p1

    .line 750
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$2700(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lio/reactivex/rxjava3/disposables/Disposable;)V

    :cond_b
    :goto_0
    return-void
.end method
