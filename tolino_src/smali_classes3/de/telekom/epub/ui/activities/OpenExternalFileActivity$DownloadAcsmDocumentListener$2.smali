.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$2;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->onDownloadAcsmDocumentFailed(Lde/telekom/epub/business/beans/BeanResultAcsmDataImport;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

.field final synthetic val$acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$2;->val$acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 121
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 122
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const-class v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 123
    iget-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$2;->val$acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    sget-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne p2, v0, :cond_0

    const-string p2, "de.telekom.epub.intent.ACTION_ADOBE_ID_ENTER"

    .line 124
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 125
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$2;->val$acsmErrorType:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    sget-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_CONTENT_ALREADY_ASSIGNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne p2, v0, :cond_1

    const-string p2, "de.telekom.epub.intent.ACTION_ADOBE_ID_CHANGE_ACCOUNT"

    .line 126
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 129
    :cond_1
    :goto_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener$2;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$DownloadAcsmDocumentListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
