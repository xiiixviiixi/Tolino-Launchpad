.class Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;
.super Landroid/os/AsyncTask;
.source "BasicViewerActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->handleTextReflowButtonClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private pdfContainsText:Z

.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

.field final synthetic val$readerType:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;I)V
    .locals 0

    .line 589
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iput p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->val$readerType:I

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 591
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->pdfContainsText:Z

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 589
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 12

    .line 596
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 597
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->val$readerType:I

    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_PDF:I

    if-ne p1, v0, :cond_2

    const/4 p1, 0x0

    new-array v0, p1, [Ljava/lang/Object;

    const-string v1, "extracting text..."

    .line 599
    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 600
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getInstance()Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;

    move-result-object v0

    .line 603
    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getScreenText()Ljava/lang/String;

    move-result-object v1

    .line 606
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 607
    iget-object v3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v3, v3, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getPageCount()D

    move-result-wide v3

    double-to-int v3, v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    const/4 v5, 0x0

    .line 609
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->isCancelled()Z

    move-result v6

    const-string v7, "\n"

    if-nez v6, :cond_0

    if-ge v5, v3, :cond_0

    int-to-double v8, v5

    add-int/lit8 v5, v5, 0x1

    int-to-double v10, v5

    .line 610
    invoke-virtual {v0, v8, v9, v10, v11}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getScreenTextBetweenPages(DD)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 611
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    int-to-double v5, v5

    .line 617
    invoke-virtual {v0, v5, v6}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->gotoPage(D)V

    .line 618
    invoke-virtual {v0}, Lde/telekom/epub/dom/rmsdk/RMSDKWrapper;->getScreenText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 620
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "[\\s\\xA0]+"

    const-string v5, ""

    invoke-virtual {v0, v3, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 621
    iput-boolean v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->pdfContainsText:Z

    .line 622
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 623
    invoke-static {}, Lde/telekom/epub/dom/text/TextExtractionManager;->getInstance()Lde/telekom/epub/dom/text/TextExtractionManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/dom/text/TextExtractionManager;->getExtraction()Lde/telekom/epub/dom/text/TextExtraction;

    move-result-object p1

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/dom/text/TextExtraction;->setText(Ljava/lang/String;)V

    .line 624
    invoke-static {}, Lde/telekom/epub/dom/text/TextExtractionManager;->getInstance()Lde/telekom/epub/dom/text/TextExtractionManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/dom/text/TextExtractionManager;->getExtraction()Lde/telekom/epub/dom/text/TextExtraction;

    move-result-object p1

    invoke-virtual {p1, v1}, Lde/telekom/epub/dom/text/TextExtraction;->updatePointers(Ljava/lang/String;)Z

    goto :goto_1

    .line 626
    :cond_1
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->pdfContainsText:Z

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 589
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 11

    .line 635
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->val$readerType:I

    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_PDF:I

    const-string v1, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    if-ne p1, v0, :cond_2

    .line 636
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->hideProgressDialog()V

    .line 637
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->isCancelled()Z

    move-result p1

    if-nez p1, :cond_4

    .line 638
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->pdfContainsText:Z

    if-eqz p1, :cond_1

    .line 640
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-class v2, Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "de.telekom.epub.intent.ACTION_START_TXT_VIEWER"

    .line 642
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x1

    const-string v2, "cde.telekom.epub.EXTRA_EXTRACTED_TEXT_AVAILABLE"

    .line 643
    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 644
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_0

    .line 645
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    .line 646
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    .line 645
    invoke-virtual {p1, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 648
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->startActivity(Landroid/content/Intent;)V

    .line 649
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    goto :goto_0

    .line 651
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_4

    .line 652
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v0, 0x7f0e061d

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 653
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const v0, 0x7f0e061c

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 654
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 655
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_0

    .line 659
    :cond_2
    iget p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->val$readerType:I

    sget v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->READER_TYPE_TXT:I

    if-ne p1, v0, :cond_4

    .line 661
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-class v2, Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "ACTION_START_PDF_VIEWER_FROM_DELIVERABLE"

    .line 662
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 663
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_3

    .line 664
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v2

    invoke-virtual {p1, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 666
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->startActivity(Landroid/content/Intent;)V

    .line 667
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/BasicViewerActivity$MainMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    :cond_4
    :goto_0
    return-void
.end method
