.class Lde/telekom/epub/ui/activities/BasicViewerActivity$14;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->onCreateDialog(I)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 2356
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 2360
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 2361
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const-class v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 2363
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object p2

    sget-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_ACCOUT_MISSING_ACTIVATION:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne p2, v0, :cond_0

    const-string p2, "de.telekom.epub.intent.ACTION_ADOBE_ID_ENTER"

    goto :goto_0

    .line 2365
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$400(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    move-result-object p2

    sget-object v0, Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;->ERROR_CONTENT_ALREADY_ASSIGNED:Lde/telekom/epub/utils/UtilsAcsmErrors$AcsmErrorType;

    if-ne p2, v0, :cond_1

    const-string p2, "de.telekom.epub.intent.ACTION_ADOBE_ID_CHANGE_ACCOUNT"

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    .line 2370
    :goto_0
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 2371
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p2}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPrimaryKey()J

    move-result-wide v0

    const-string p2, "com.telekom.epub.application.EXTRA_PK_DELIVERABLE"

    invoke-virtual {p1, p2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 2372
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->startActivity(Landroid/content/Intent;)V

    .line 2373
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$14;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->finish()V

    return-void
.end method
