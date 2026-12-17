.class final Lde/telekom/epub/reader/OpenReaderHandler$3;
.super Ljava/lang/Object;
.source "OpenReaderHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/OpenReaderHandler;->showDownloadFailedDialog(Landroid/content/Context;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$fail:Ljava/lang/Throwable;

.field final synthetic val$listener:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;


# direct methods
.method constructor <init>(Ljava/lang/Throwable;Landroid/content/Context;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lde/telekom/epub/reader/OpenReaderHandler$3;->val$fail:Ljava/lang/Throwable;

    iput-object p2, p0, Lde/telekom/epub/reader/OpenReaderHandler$3;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/reader/OpenReaderHandler$3;->val$listener:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 208
    iget-object v0, p0, Lde/telekom/epub/reader/OpenReaderHandler$3;->val$fail:Ljava/lang/Throwable;

    iget-object v1, p0, Lde/telekom/epub/reader/OpenReaderHandler$3;->val$context:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lde/telekom/epub/ui/dialog/DialogFactory;->createExceptionDialog(Ljava/lang/Throwable;Landroid/content/Context;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 209
    iget-object v1, p0, Lde/telekom/epub/reader/OpenReaderHandler$3;->val$listener:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    invoke-interface {v1, v0}, Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;->onNotifyCustomer(Landroid/app/Dialog;)V

    return-void
.end method
