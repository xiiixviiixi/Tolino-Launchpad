.class final Lde/telekom/epub/business/BookFileTracker$makeCallback$1;
.super Lkotlin/jvm/internal/Lambda;
.source "BookFileTracker.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/business/BookFileTracker;->makeCallback(Lde/telekom/epub/business/BookFileTracker$EventType;)Lkotlin/jvm/functions/Function1;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Object;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        ""
    }
    k = 0x3
    mv = {
        0x1,
        0x5,
        0x1
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $errId:I

.field final synthetic this$0:Lde/telekom/epub/business/BookFileTracker;


# direct methods
.method constructor <init>(Lde/telekom/epub/business/BookFileTracker;I)V
    .locals 0

    iput-object p1, p0, Lde/telekom/epub/business/BookFileTracker$makeCallback$1;->this$0:Lde/telekom/epub/business/BookFileTracker;

    iput p2, p0, Lde/telekom/epub/business/BookFileTracker$makeCallback$1;->$errId:I

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method

.method private static final invoke$lambda-0(Lde/telekom/epub/business/BookFileTracker;I)V
    .locals 1

    const-string/jumbo v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 204
    invoke-static {p0}, Lde/telekom/epub/business/BookFileTracker;->access$getApplication$p(Lde/telekom/epub/business/BookFileTracker;)Lde/telekom/epub/application/EPubApplication;

    move-result-object p0

    invoke-virtual {p0}, Lde/telekom/epub/application/EPubApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x1

    .line 203
    invoke-static {p0, p1, v0}, Lde/telekom/epub/ui/dialog/TelekomToast;->makeText(Landroid/content/Context;II)Lde/telekom/epub/ui/dialog/TelekomToast;

    move-result-object p0

    .line 208
    invoke-virtual {p0}, Lde/telekom/epub/ui/dialog/TelekomToast;->show()V

    return-void
.end method

.method public static synthetic lambda$Kj2GUuHX7Opo-1LozSWmDS2i6Ag(Lde/telekom/epub/business/BookFileTracker;I)V
    .locals 0

    invoke-static {p0, p1}, Lde/telekom/epub/business/BookFileTracker$makeCallback$1;->invoke$lambda-0(Lde/telekom/epub/business/BookFileTracker;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 197
    invoke-virtual {p0, p1}, Lde/telekom/epub/business/BookFileTracker$makeCallback$1;->invoke(Ljava/lang/Object;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;)V
    .locals 3

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 198
    instance-of v0, p1, Ljava/lang/Exception;

    if-eqz v0, :cond_0

    .line 199
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Book add/remove failed:"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Forest;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 200
    sget-object v0, Ltimber/log/Timber;->Forest:Ltimber/log/Timber$Forest;

    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {v0, p1}, Ltimber/log/Timber$Forest;->e(Ljava/lang/Throwable;)V

    .line 202
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iget-object v0, p0, Lde/telekom/epub/business/BookFileTracker$makeCallback$1;->this$0:Lde/telekom/epub/business/BookFileTracker;

    iget v1, p0, Lde/telekom/epub/business/BookFileTracker$makeCallback$1;->$errId:I

    new-instance v2, Lde/telekom/epub/business/-$$Lambda$BookFileTracker$makeCallback$1$Kj2GUuHX7Opo-1LozSWmDS2i6Ag;

    invoke-direct {v2, v0, v1}, Lde/telekom/epub/business/-$$Lambda$BookFileTracker$makeCallback$1$Kj2GUuHX7Opo-1LozSWmDS2i6Ag;-><init>(Lde/telekom/epub/business/BookFileTracker;I)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method
