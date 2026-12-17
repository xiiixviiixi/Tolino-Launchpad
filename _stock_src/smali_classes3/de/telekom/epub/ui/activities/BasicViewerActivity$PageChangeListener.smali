.class public Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/interfaces/OnPageChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "PageChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method protected constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 900
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageChanged(DZ)V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 907
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "onPageChanged(): new page number = %s"

    invoke-static {v1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 908
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;

    invoke-direct {v1, p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$1;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;DZ)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 955
    iget-object p3, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {p3, p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->checkForDogEarsOnPages(D)V

    double-to-int p1, p1

    .line 956
    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationChapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigationChapterName:Lde/telekom/epub/ui/views/TelekomTextView;

    invoke-virtual {p2}, Lde/telekom/epub/ui/views/TelekomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const-string p2, "-"

    :goto_0
    invoke-static {p1, v2, p2}, Lde/telekom/epub/utils/Benchmarker;->endPageTurn(IILjava/lang/String;)V

    return-void
.end method

.method public onPageFailed()V
    .locals 2

    .line 965
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$2;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener$2;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
