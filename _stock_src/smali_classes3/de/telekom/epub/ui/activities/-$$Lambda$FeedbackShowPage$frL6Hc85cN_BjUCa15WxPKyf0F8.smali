.class public final synthetic Lde/telekom/epub/ui/activities/-$$Lambda$FeedbackShowPage$frL6Hc85cN_BjUCa15WxPKyf0F8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/FeedbackShowPage;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/FeedbackShowPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$FeedbackShowPage$frL6Hc85cN_BjUCa15WxPKyf0F8;->f$0:Lde/telekom/epub/ui/activities/FeedbackShowPage;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/-$$Lambda$FeedbackShowPage$frL6Hc85cN_BjUCa15WxPKyf0F8;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/-$$Lambda$FeedbackShowPage$frL6Hc85cN_BjUCa15WxPKyf0F8;->f$0:Lde/telekom/epub/ui/activities/FeedbackShowPage;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/-$$Lambda$FeedbackShowPage$frL6Hc85cN_BjUCa15WxPKyf0F8;->f$1:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/activities/FeedbackShowPage;->lambda$rotateShowScreenshot$1$FeedbackShowPage(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
