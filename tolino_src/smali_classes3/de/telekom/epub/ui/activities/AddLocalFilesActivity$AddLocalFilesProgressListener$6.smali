.class Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;
.super Ljava/lang/Object;
.source "AddLocalFilesActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->getGoToLastReadBookListener(Lde/telekom/epub/business/beans/BeanDeliverable;)Landroid/content/DialogInterface$OnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

.field final synthetic val$lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->val$lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 261
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 262
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->val$lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz p1, :cond_2

    .line 263
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result p1

    sget-object p2, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_TENG:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget p2, p2, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-eq p1, p2, :cond_1

    .line 264
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefRenderingEngineSelection()I

    move-result p1

    sget-object p2, Lde/telekom/epub/application/Globals$ReaderEngines;->LITES_READIUM:Lde/telekom/epub/application/Globals$ReaderEngines;

    iget p2, p2, Lde/telekom/epub/application/Globals$ReaderEngines;->value:I

    if-ne p1, p2, :cond_0

    goto :goto_0

    .line 267
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->val$lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    new-instance v0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6$1;-><init>(Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;)V

    invoke-static {p1, p2, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->shouldOpenWithLites(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;)V

    goto :goto_1

    .line 265
    :cond_1
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->val$lastReadBook:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->openReader(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    .line 291
    :cond_2
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener$6;->this$1:Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/AddLocalFilesActivity$AddLocalFilesProgressListener;->this$0:Lde/telekom/epub/ui/activities/AddLocalFilesActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/AddLocalFilesActivity;->access$200(Lde/telekom/epub/ui/activities/AddLocalFilesActivity;)V

    return-void
.end method
