.class final Lde/telekom/epub/reader/OpenReaderHandler$1;
.super Ljava/lang/Object;
.source "OpenReaderHandler.java"

# interfaces
.implements Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/OpenReaderHandler;->getOpeningIntent(Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field dialog:Landroid/app/Dialog;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$listener:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lde/telekom/epub/reader/OpenReaderHandler$1;->val$listener:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    iput-object p2, p0, Lde/telekom/epub/reader/OpenReaderHandler$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public killActivity()V
    .locals 4

    .line 82
    iget-object v0, p0, Lde/telekom/epub/reader/OpenReaderHandler$1;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 83
    iget-object v0, p0, Lde/telekom/epub/reader/OpenReaderHandler$1;->val$context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lde/telekom/epub/reader/OpenReaderHandler$1;->val$context:Landroid/content/Context;

    move-object v3, v2

    check-cast v3, Landroid/app/Activity;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public showDialog(Landroid/app/Dialog;)V
    .locals 1

    .line 77
    iput-object p1, p0, Lde/telekom/epub/reader/OpenReaderHandler$1;->dialog:Landroid/app/Dialog;

    .line 78
    iget-object v0, p0, Lde/telekom/epub/reader/OpenReaderHandler$1;->val$listener:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    invoke-interface {v0, p1}, Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;->onNotifyCustomer(Landroid/app/Dialog;)V

    return-void
.end method
