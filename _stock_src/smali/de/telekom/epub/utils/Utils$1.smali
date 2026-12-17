.class final Lde/telekom/epub/utils/Utils$1;
.super Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
.source "Utils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/utils/Utils;->appendClippingTextToFile(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
        "Lde/telekom/epub/business/beans/BeanResultDataImport;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 386
    invoke-direct {p0}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public onCallFinished(Lde/telekom/epub/business/beans/BeanResultDataImport;)V
    .locals 1

    .line 400
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0e0509

    .line 401
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 402
    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->updateTitleOfNotesDeliverable(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 386
    check-cast p1, Lde/telekom/epub/business/beans/BeanResultDataImport;

    invoke-virtual {p0, p1}, Lde/telekom/epub/utils/Utils$1;->onCallFinished(Lde/telekom/epub/business/beans/BeanResultDataImport;)V

    return-void
.end method

.method public onProgressChanged()V
    .locals 0

    return-void
.end method
