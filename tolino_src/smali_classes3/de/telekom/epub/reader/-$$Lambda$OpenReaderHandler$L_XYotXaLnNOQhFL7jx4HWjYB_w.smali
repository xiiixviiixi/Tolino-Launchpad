.class public final synthetic Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L_XYotXaLnNOQhFL7jx4HWjYB_w;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Action;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Lde/telekom/epub/business/beans/BeanDeliverable;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L_XYotXaLnNOQhFL7jx4HWjYB_w;->f$0:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    iput-object p2, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L_XYotXaLnNOQhFL7jx4HWjYB_w;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L_XYotXaLnNOQhFL7jx4HWjYB_w;->f$2:Lde/telekom/epub/business/beans/BeanDeliverable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L_XYotXaLnNOQhFL7jx4HWjYB_w;->f$0:Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;

    iget-object v1, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L_XYotXaLnNOQhFL7jx4HWjYB_w;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lde/telekom/epub/reader/-$$Lambda$OpenReaderHandler$L_XYotXaLnNOQhFL7jx4HWjYB_w;->f$2:Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-static {v0, v1, v2}, Lde/telekom/epub/reader/OpenReaderHandler;->lambda$downloadDeliverable$3(Lde/telekom/epub/reader/OpenReaderHandler$OnOpeningIntent;Landroid/content/Context;Lde/telekom/epub/business/beans/BeanDeliverable;)V

    return-void
.end method
