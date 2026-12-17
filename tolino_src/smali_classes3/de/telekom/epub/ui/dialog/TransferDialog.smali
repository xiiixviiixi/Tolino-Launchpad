.class public final Lde/telekom/epub/ui/dialog/TransferDialog;
.super Landroid/app/Dialog;
.source "TransferDialog.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/dialog/TransferDialog$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000V\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B%\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u00a2\u0006\u0002\u0010\tB#\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\n\u001a\u00020\u000b\u0012\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u00a2\u0006\u0002\u0010\u000cJ\u0010\u0010\u0014\u001a\u00020\u00082\u0006\u0010\u0015\u001a\u00020\u0016H\u0002J\u000e\u0010\u0017\u001a\u00020\u00082\u0006\u0010\u0018\u001a\u00020\u0019J\u0010\u0010\u001a\u001a\u00020\u00082\u0006\u0010\n\u001a\u00020\u000bH\u0002J\u0008\u0010\u001b\u001a\u00020\u0008H\u0002J\u000e\u0010\u001c\u001a\u00020\u00082\u0006\u0010\u0018\u001a\u00020\u001dR\u0010\u0010\r\u001a\u0004\u0018\u00010\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0011\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lde/telekom/epub/ui/dialog/TransferDialog;",
        "Landroid/app/Dialog;",
        "context",
        "Landroid/content/Context;",
        "multiHandle",
        "Lde/telekom/epub/business/MultiTransferHandle;",
        "onAbort",
        "Lkotlin/Function0;",
        "",
        "(Landroid/content/Context;Lde/telekom/epub/business/MultiTransferHandle;Lkotlin/jvm/functions/Function0;)V",
        "handle",
        "Lde/telekom/epub/business/TransferHandle;",
        "(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;Lkotlin/jvm/functions/Function0;)V",
        "coverDisposable",
        "Lio/reactivex/rxjava3/disposables/Disposable;",
        "handler",
        "Landroid/os/Handler;",
        "multiTransferHandle",
        "totalLengthFormat",
        "",
        "loadCover",
        "deliverable",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        "nextDeliverable",
        "progress",
        "Lde/telekom/epub/business/TransferProgressNextDeliverable;",
        "refreshDownloadInfo",
        "setInfoFromDeliverable",
        "setProgress",
        "Lde/telekom/epub/business/DeliverableTransferProgress;",
        "ePub_V200_eInk_api19Release"
    }
    k = 0x1
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field private coverDisposable:Lio/reactivex/rxjava3/disposables/Disposable;

.field private handle:Lde/telekom/epub/business/TransferHandle;

.field private final handler:Landroid/os/Handler;

.field private multiTransferHandle:Lde/telekom/epub/business/MultiTransferHandle;

.field private onAbort:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final totalLengthFormat:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/business/MultiTransferHandle;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lde/telekom/epub/business/MultiTransferHandle;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "multiHandle"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onAbort"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 55
    invoke-virtual {p2}, Lde/telekom/epub/business/MultiTransferHandle;->getHandles()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/TransferHandle;

    .line 53
    invoke-direct {p0, p1, v0, p3}, Lde/telekom/epub/ui/dialog/TransferDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;Lkotlin/jvm/functions/Function0;)V

    .line 57
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->multiTransferHandle:Lde/telekom/epub/business/MultiTransferHandle;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/business/TransferHandle;Lkotlin/jvm/functions/Function0;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lde/telekom/epub/business/TransferHandle;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "handle"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onAbort"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0f0111

    .line 32
    invoke-direct {p0, p1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 30
    iput-object p2, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->handle:Lde/telekom/epub/business/TransferHandle;

    .line 31
    iput-object p3, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->onAbort:Lkotlin/jvm/functions/Function0;

    .line 34
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2}, Landroid/os/Handler;-><init>()V

    iput-object p2, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->handler:Landroid/os/Handler;

    const p2, 0x7f0b0141

    .line 39
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TransferDialog;->setContentView(I)V

    const/4 p2, 0x1

    .line 40
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TransferDialog;->setCancelable(Z)V

    const/4 p2, 0x0

    .line 41
    invoke-virtual {p0, p2}, Lde/telekom/epub/ui/dialog/TransferDialog;->setCanceledOnTouchOutside(Z)V

    const p2, 0x7f0e0372

    .line 44
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "context.getString(R.stri\u2026text_total_length_format)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->totalLengthFormat:Ljava/lang/String;

    .line 47
    sget p1, Lde/telekom/epub/R$id;->cancelButton:I

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/shamanland/fonticon/FontIconView;

    new-instance p2, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$rIrqXhrA06qdJT12XytFxUUEsvY;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$rIrqXhrA06qdJT12XytFxUUEsvY;-><init>(Lde/telekom/epub/ui/dialog/TransferDialog;)V

    invoke-virtual {p1, p2}, Lcom/shamanland/fonticon/FontIconView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 48
    new-instance p1, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$ZRdLRFjSG7mGN9HNN1S9mBtRqUY;

    invoke-direct {p1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$ZRdLRFjSG7mGN9HNN1S9mBtRqUY;-><init>(Lde/telekom/epub/ui/dialog/TransferDialog;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/TransferDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 50
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->setInfoFromDeliverable()V

    return-void
.end method

.method private static final _init_$lambda-0(Lde/telekom/epub/ui/dialog/TransferDialog;Landroid/view/View;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->cancel()V

    return-void
.end method

.method private static final _init_$lambda-1(Lde/telekom/epub/ui/dialog/TransferDialog;Landroid/content/DialogInterface;)V
    .locals 0

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    iget-object p0, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->onAbort:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public static synthetic lambda$O3Fc9-KHxyySoON0O47zQ1xNBAE(Lde/telekom/epub/ui/dialog/TransferDialog;Lde/telekom/epub/business/TransferProgressNextDeliverable;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/TransferDialog;->nextDeliverable$lambda-6(Lde/telekom/epub/ui/dialog/TransferDialog;Lde/telekom/epub/business/TransferProgressNextDeliverable;)V

    return-void
.end method

.method public static synthetic lambda$ZRdLRFjSG7mGN9HNN1S9mBtRqUY(Lde/telekom/epub/ui/dialog/TransferDialog;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/TransferDialog;->_init_$lambda-1(Lde/telekom/epub/ui/dialog/TransferDialog;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic lambda$kEU6DQ2W2-GW2vK-RpRNI59rxgQ(Lde/telekom/epub/business/DeliverableTransferProgress;Lde/telekom/epub/ui/dialog/TransferDialog;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/TransferDialog;->setProgress$lambda-5(Lde/telekom/epub/business/DeliverableTransferProgress;Lde/telekom/epub/ui/dialog/TransferDialog;)V

    return-void
.end method

.method public static synthetic lambda$rIrqXhrA06qdJT12XytFxUUEsvY(Lde/telekom/epub/ui/dialog/TransferDialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/TransferDialog;->_init_$lambda-0(Lde/telekom/epub/ui/dialog/TransferDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic lambda$vkubDQGqUOXF9Wfo05HqHe_Wxgw(Lde/telekom/epub/ui/dialog/TransferDialog;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/ui/dialog/TransferDialog;->setInfoFromDeliverable$lambda-3(Lde/telekom/epub/ui/dialog/TransferDialog;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public static synthetic lambda$wjR58qw-7FAdJr0kJYrTIucteCI(Lokhttp3/ResponseBody;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->setInfoFromDeliverable$lambda-2(Lokhttp3/ResponseBody;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private final loadCover(Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 4

    .line 146
    new-instance v0, Lde/telekom/epub/ui/dialog/TransferDialog$loadCover$coverImageProviderListener$1;

    invoke-direct {v0}, Lde/telekom/epub/ui/dialog/TransferDialog$loadCover$coverImageProviderListener$1;-><init>()V

    check-cast v0, Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;

    .line 152
    new-instance v1, Lde/telekom/epub/provider/CoverImageProvider;

    invoke-direct {v1}, Lde/telekom/epub/provider/CoverImageProvider;-><init>()V

    .line 153
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object p1

    const/4 v3, 0x1

    invoke-virtual {v1, v2, p1, v0, v3}, Lde/telekom/epub/provider/CoverImageProvider;->getImage(Ljava/lang/String;Lde/telekom/epub/business/types/PublishingType;Lde/telekom/epub/provider/interfaces/CoverImageProviderListener;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 155
    :cond_0
    sget v0, Lde/telekom/epub/R$id;->coverImgView:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_0
    return-void
.end method

.method private static final nextDeliverable$lambda-6(Lde/telekom/epub/ui/dialog/TransferDialog;Lde/telekom/epub/business/TransferProgressNextDeliverable;)V
    .locals 5

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$progress"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 188
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->multiTransferHandle:Lde/telekom/epub/business/MultiTransferHandle;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-boolean v3, Lkotlin/_Assertions;->ENABLED:Z

    if-eqz v3, :cond_2

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/AssertionError;

    const-string p1, "Assertion failed"

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    check-cast p0, Ljava/lang/Throwable;

    throw p0

    .line 189
    :cond_2
    :goto_1
    sget v0, Lde/telekom/epub/R$id;->progressBar:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 190
    sget v0, Lde/telekom/epub/R$id;->progressBar:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 192
    invoke-virtual {p1}, Lde/telekom/epub/business/TransferProgressNextDeliverable;->getHandle()Lde/telekom/epub/business/TransferHandle;

    move-result-object v0

    invoke-direct {p0, v0}, Lde/telekom/epub/ui/dialog/TransferDialog;->refreshDownloadInfo(Lde/telekom/epub/business/TransferHandle;)V

    .line 194
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->multiTransferHandle:Lde/telekom/epub/business/MultiTransferHandle;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lde/telekom/epub/business/MultiTransferHandle;->getHandles()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1}, Lde/telekom/epub/business/TransferProgressNextDeliverable;->getHandle()Lde/telekom/epub/business/TransferHandle;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    add-int/2addr p1, v1

    .line 195
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->multiTransferHandle:Lde/telekom/epub/business/MultiTransferHandle;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lde/telekom/epub/business/MultiTransferHandle;->getHandles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 197
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 198
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 199
    sget-object v3, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    iget-object v3, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->totalLengthFormat:Ljava/lang/String;

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v0, v4, v2

    invoke-static {v4, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "java.lang.String.format(format, *args)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 201
    sget v1, Lde/telekom/epub/R$id;->progressTxtView:I

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    sget p1, Lde/telekom/epub/R$id;->totalLengthTxtView:I

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/views/TelekomTextView;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private final refreshDownloadInfo(Lde/telekom/epub/business/TransferHandle;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->handle:Lde/telekom/epub/business/TransferHandle;

    .line 62
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->setInfoFromDeliverable()V

    return-void
.end method

.method private final setInfoFromDeliverable()V
    .locals 12

    .line 66
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->handle:Lde/telekom/epub/business/TransferHandle;

    invoke-virtual {v0}, Lde/telekom/epub/business/TransferHandle;->getDeliverable()Lde/telekom/epub/business/beans/BeanDeliverable;

    move-result-object v0

    .line 67
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFKeyPublishing()J

    move-result-wide v1

    invoke-static {v1, v2}, Lde/telekom/epub/business/DataFacade;->getPublishingById(J)Lde/telekom/epub/business/beans/BeanPublishing;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 69
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanPublishing;->getType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 70
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v3, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    sget-boolean v3, Lkotlin/_Assertions;->ENABLED:Z

    if-eqz v3, :cond_2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Assertion failed"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    check-cast v0, Ljava/lang/Throwable;

    throw v0

    .line 73
    :cond_2
    :goto_1
    sget v2, Lde/telekom/epub/R$id;->headerText:I

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    iget-object v3, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->handle:Lde/telekom/epub/business/TransferHandle;

    invoke-virtual {v3}, Lde/telekom/epub/business/TransferHandle;->getType()Lde/telekom/epub/business/TransferType;

    move-result-object v3

    sget-object v6, Lde/telekom/epub/ui/dialog/TransferDialog$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v3}, Lde/telekom/epub/business/TransferType;->ordinal()I

    move-result v3

    aget v3, v6, v3

    const/4 v6, 0x2

    if-eq v3, v5, :cond_4

    if-ne v3, v6, :cond_3

    const v3, 0x7f0e0473

    goto :goto_2

    .line 75
    :cond_3
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    :cond_4
    const v3, 0x7f0e046b

    .line 73
    :goto_2
    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(I)V

    .line 78
    sget v2, Lde/telekom/epub/R$id;->authorTxtView:I

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getAuthorString()Ljava/lang/String;

    move-result-object v3

    const-string v7, ""

    if-nez v3, :cond_5

    move-object v3, v7

    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_3

    :cond_5
    check-cast v3, Ljava/lang/CharSequence;

    :goto_3
    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    sget v2, Lde/telekom/epub/R$id;->titleTxtView:I

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getTitle()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_6

    move-object v3, v7

    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_4

    :cond_6
    check-cast v3, Ljava/lang/CharSequence;

    :goto_4
    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    sget v2, Lde/telekom/epub/R$id;->formatTxtView:I

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getType()Lde/telekom/epub/business/types/DocumentType;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v8, Lde/telekom/epub/ui/dialog/TransferDialog$WhenMappings;->$EnumSwitchMapping$1:[I

    invoke-virtual {v3}, Lde/telekom/epub/business/types/DocumentType;->ordinal()I

    move-result v3

    aget v3, v8, v3

    if-eq v3, v5, :cond_b

    if-eq v3, v6, :cond_a

    const/4 v8, 0x3

    if-eq v3, v8, :cond_9

    const/4 v8, 0x4

    if-eq v3, v8, :cond_8

    const/4 v8, 0x5

    if-ne v3, v8, :cond_7

    .line 87
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    const v8, 0x7f0e00b0

    invoke-virtual {v3, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_5

    :cond_7
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 86
    :cond_8
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    const v8, 0x7f0e00ae

    invoke-virtual {v3, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_5

    .line 85
    :cond_9
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    const v8, 0x7f0e00b2

    invoke-virtual {v3, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_5

    .line 84
    :cond_a
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    const v8, 0x7f0e00b1

    invoke-virtual {v3, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_5

    .line 83
    :cond_b
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->getContext()Landroid/content/Context;

    move-result-object v3

    const v8, 0x7f0e00af

    invoke-virtual {v3, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    .line 82
    :goto_5
    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 91
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDate()J

    move-result-wide v2

    const-wide/16 v8, 0x0

    const/16 v10, 0x8

    cmp-long v11, v2, v8

    if-eqz v11, :cond_e

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/business/types/PublishingType;->EDATA:Lde/telekom/epub/business/types/PublishingType;

    if-ne v2, v3, :cond_c

    goto :goto_6

    :cond_c
    const-string v2, "dd.MM.yyyy"

    .line 95
    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDate()J

    move-result-wide v8

    invoke-static {v2, v8, v9}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_d

    check-cast v2, Ljava/lang/String;

    .line 96
    sget v3, Lde/telekom/epub/R$id;->pubDateTxtView:I

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v3, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    sget v2, Lde/telekom/epub/R$id;->pubDateAreaView:I

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_7

    .line 95
    :cond_d
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type kotlin.String"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 93
    :cond_e
    :goto_6
    sget v2, Lde/telekom/epub/R$id;->pubDateAreaView:I

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 101
    :goto_7
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanPublishing;->getPublisher()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_f

    goto :goto_8

    :cond_f
    move-object v7, v1

    .line 102
    :goto_8
    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_10

    const/4 v4, 0x1

    :cond_10
    if-eqz v4, :cond_11

    .line 103
    sget v1, Lde/telekom/epub/R$id;->publisherTxtView:I

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {v1, v7}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9

    .line 105
    :cond_11
    sget v1, Lde/telekom/epub/R$id;->publisherAreaView:I

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 108
    :goto_9
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->coverDisposable:Lio/reactivex/rxjava3/disposables/Disposable;

    if-nez v1, :cond_12

    goto :goto_a

    :cond_12
    invoke-interface {v1}, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V

    :goto_a
    const/4 v1, 0x0

    .line 109
    iput-object v1, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->coverDisposable:Lio/reactivex/rxjava3/disposables/Disposable;

    .line 111
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->handle:Lde/telekom/epub/business/TransferHandle;

    invoke-virtual {v2}, Lde/telekom/epub/business/TransferHandle;->getType()Lde/telekom/epub/business/TransferType;

    move-result-object v2

    sget-object v3, Lde/telekom/epub/business/TransferType;->Download:Lde/telekom/epub/business/TransferType;

    if-ne v2, v3, :cond_14

    .line 112
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->isDefaultCover()Z

    move-result v2

    if-nez v2, :cond_15

    .line 114
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_13

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v2

    if-eqz v2, :cond_13

    .line 115
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getScaledcoverUrl()Ljava/lang/String;

    move-result-object v2

    .line 116
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getPublishingType()Lde/telekom/epub/business/types/PublishingType;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/types/PublishingType;->getIntValue()I

    move-result v0

    .line 115
    invoke-static {v2, v0}, Lde/telekom/epub/persistence/BitmapManager;->createSizeParameterEnhancedUrl(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    .line 118
    :cond_13
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDeliverable;->getFrontcoverUrl()Ljava/lang/String;

    move-result-object v0

    :goto_b
    if-eqz v0, :cond_15

    .line 129
    invoke-static {v0}, Landroid/webkit/URLUtil;->isValidUrl(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 130
    invoke-static {v0, v1, v6, v1}, Lde/telekom/epub/business/rxnet/progress/FileTransferHelper;->downloadScreenshot$default(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    sget-object v1, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$wjR58qw-7FAdJr0kJYrTIucteCI;->INSTANCE:Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$wjR58qw-7FAdJr0kJYrTIucteCI;

    .line 131
    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->map(Lio/reactivex/rxjava3/functions/Function;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 132
    invoke-static {}, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 133
    invoke-static {}, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;

    move-result-object v0

    .line 134
    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$vkubDQGqUOXF9Wfo05HqHe_Wxgw;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$vkubDQGqUOXF9Wfo05HqHe_Wxgw;-><init>(Lde/telekom/epub/ui/dialog/TransferDialog;)V

    .line 136
    sget-object v2, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-instance v3, Lde/telekom/epub/ui/dialog/-$$Lambda$m2X1vyl4CqU37U8_DU_3lIVbTkU;

    invoke-direct {v3, v2}, Lde/telekom/epub/ui/dialog/-$$Lambda$m2X1vyl4CqU37U8_DU_3lIVbTkU;-><init>(Ltimber/log/Timber$Forest;)V

    .line 134
    invoke-virtual {v0, v1, v3}, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;

    move-result-object v0

    .line 130
    iput-object v0, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->coverDisposable:Lio/reactivex/rxjava3/disposables/Disposable;

    goto :goto_c

    .line 139
    :cond_14
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->handle:Lde/telekom/epub/business/TransferHandle;

    invoke-virtual {v1}, Lde/telekom/epub/business/TransferHandle;->getType()Lde/telekom/epub/business/TransferType;

    move-result-object v1

    sget-object v2, Lde/telekom/epub/business/TransferType;->Upload:Lde/telekom/epub/business/TransferType;

    if-ne v1, v2, :cond_15

    .line 140
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/dialog/TransferDialog;->loadCover(Lde/telekom/epub/business/beans/BeanDeliverable;)V

    :cond_15
    :goto_c
    return-void
.end method

.method private static final setInfoFromDeliverable$lambda-2(Lokhttp3/ResponseBody;)Landroid/graphics/Bitmap;
    .locals 0

    .line 131
    invoke-virtual {p0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static final setInfoFromDeliverable$lambda-3(Lde/telekom/epub/ui/dialog/TransferDialog;Landroid/graphics/Bitmap;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 135
    sget v0, Lde/telekom/epub/R$id;->coverImgView:I

    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private static final setProgress$lambda-5(Lde/telekom/epub/business/DeliverableTransferProgress;Lde/telekom/epub/ui/dialog/TransferDialog;)V
    .locals 7

    const-string v0, "$progress"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 161
    invoke-virtual {p0}, Lde/telekom/epub/business/DeliverableTransferProgress;->getBytesTransferred()I

    move-result v0

    .line 162
    invoke-virtual {p0}, Lde/telekom/epub/business/DeliverableTransferProgress;->getBytesTotal()I

    move-result p0

    .line 164
    sget v1, Lde/telekom/epub/R$id;->progressBar:I

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 165
    sget v1, Lde/telekom/epub/R$id;->progressBar:I

    invoke-virtual {p1, v1}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ProgressBar;

    invoke-virtual {v1, p0}, Landroid/widget/ProgressBar;->setMax(I)V

    int-to-long v1, p0

    .line 166
    invoke-static {v1, v2}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v1

    .line 168
    iget-object v2, p1, Lde/telekom/epub/ui/dialog/TransferDialog;->multiTransferHandle:Lde/telekom/epub/business/MultiTransferHandle;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    int-to-long v4, v0

    .line 170
    invoke-static {v4, v5}, Lde/telekom/epub/utils/Utils;->formatFileSize(J)Ljava/lang/String;

    move-result-object v2

    .line 171
    sget-object v4, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    iget-object v4, p1, Lde/telekom/epub/ui/dialog/TransferDialog;->totalLengthFormat:Ljava/lang/String;

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v1, v6, v3

    invoke-static {v6, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "java.lang.String.format(format, *args)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 173
    sget v4, Lde/telekom/epub/R$id;->progressBar:I

    invoke-virtual {p1, v4}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ProgressBar;

    invoke-virtual {v4, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 174
    sget v0, Lde/telekom/epub/R$id;->progressBar:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    invoke-virtual {v0, p0}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 176
    sget p0, Lde/telekom/epub/R$id;->progressTxtView:I

    invoke-virtual {p1, p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/views/TelekomTextView;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 177
    sget p0, Lde/telekom/epub/R$id;->totalLengthTxtView:I

    invoke-virtual {p1, p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/views/TelekomTextView;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 178
    sget p0, Lde/telekom/epub/R$id;->sizeTxtView:I

    invoke-virtual {p1, p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/views/TelekomTextView;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 180
    :cond_0
    sget-object p0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    new-array v0, v3, [Ljava/lang/Object;

    const-string v2, "transfer -> Single-file progress ignored on multi-file transfer dialog"

    invoke-virtual {p0, v2, v0}, Ltimber/log/Timber$Forest;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 181
    sget p0, Lde/telekom/epub/R$id;->sizeTxtView:I

    invoke-virtual {p1, p0}, Lde/telekom/epub/ui/dialog/TransferDialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Lde/telekom/epub/ui/views/TelekomTextView;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public final nextDeliverable(Lde/telekom/epub/business/TransferProgressNextDeliverable;)V
    .locals 2

    const-string v0, "progress"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 187
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->handler:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$O3Fc9-KHxyySoON0O47zQ1xNBAE;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$O3Fc9-KHxyySoON0O47zQ1xNBAE;-><init>(Lde/telekom/epub/ui/dialog/TransferDialog;Lde/telekom/epub/business/TransferProgressNextDeliverable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final setProgress(Lde/telekom/epub/business/DeliverableTransferProgress;)V
    .locals 2

    const-string v0, "progress"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 160
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TransferDialog;->handler:Landroid/os/Handler;

    new-instance v1, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$kEU6DQ2W2-GW2vK-RpRNI59rxgQ;

    invoke-direct {v1, p1, p0}, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$kEU6DQ2W2-GW2vK-RpRNI59rxgQ;-><init>(Lde/telekom/epub/business/DeliverableTransferProgress;Lde/telekom/epub/ui/dialog/TransferDialog;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
