.class Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;
.super Ljava/lang/Object;
.source "BookmarkBrowserDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DialogClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$1;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;-><init>(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)V

    return-void
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->onSaveButtonClicked()V

    return-void
.end method

.method private fixUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "http://"

    .line 48
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "https://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_3

    .line 52
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "http"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    const-string v0, "http:"

    .line 57
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "https:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_2
    const-string v0, "http:/"

    .line 58
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "https:/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    const-string v0, ":"

    const-string v1, "://"

    .line 61
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_4
    :goto_0
    const-string v0, "/"

    const-string v1, "//"

    .line 59
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_5
    :goto_1
    return-object p1

    .line 53
    :cond_6
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_7
    :goto_3
    return-object p1
.end method

.method private onSaveButtonClicked()V
    .locals 7

    .line 69
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$700(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->fixUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 70
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 71
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$900(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getPrimaryKey()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lde/telekom/epub/business/DataFacade;->doesBookmarkAlreadyExists(Ljava/lang/String;J)Z

    move-result v2

    invoke-static {v1, v2}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$802(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;Z)Z

    .line 72
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$800(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 73
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$1000(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)V

    return-void

    .line 76
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$900(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setUrl(Ljava/lang/String;)V

    .line 77
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$500(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 78
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$900(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    move-result-object v1

    invoke-virtual {v1, v0}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setTitle(Ljava/lang/String;)V

    .line 79
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 80
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v2}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$900(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setLastUsageDate(J)V

    .line 81
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v2}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$900(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    move-result-object v2

    invoke-virtual {v2}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getPrimaryKey()J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-nez v6, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_2

    .line 83
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v2}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$900(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->setCreationDate(J)V

    .line 84
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$900(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->insertBookmarkBrowser(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)J

    move-result-wide v0

    .line 85
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v2}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$200(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;->onBookmarkBrowserInserted(J)V

    goto :goto_1

    .line 87
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$900(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->updateBookmarkBrowser(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V

    .line 88
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$200(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$900(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    move-result-object v1

    invoke-interface {v0, v1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;->onBookmarkBrowserUpdated(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V

    .line 90
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->dismiss()V

    :cond_3
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 33
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$000(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/view/View;

    move-result-object v0

    if-eq p1, v0, :cond_3

    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$100(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 36
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$300(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 37
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->onSaveButtonClicked()V

    goto :goto_1

    .line 38
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$400(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/view/View;

    move-result-object v0

    const-string v1, ""

    if-ne p1, v0, :cond_2

    .line 39
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$500(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 40
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$600(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_4

    .line 41
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$700(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 42
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$300(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Landroid/widget/Button;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    goto :goto_1

    .line 34
    :cond_3
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->dismiss()V

    .line 35
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$DialogClickListener;->this$0:Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;->access$200(Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog;)Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/dialog/BookmarkBrowserDialog$BookmarkBrowserStorageListener;->onBookmarkBrowserCreationCanceled()V

    :cond_4
    :goto_1
    return-void
.end method
