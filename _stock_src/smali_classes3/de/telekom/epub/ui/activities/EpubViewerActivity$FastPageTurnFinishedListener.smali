.class Lde/telekom/epub/ui/activities/EpubViewerActivity$FastPageTurnFinishedListener;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/EpubView$OnFastPageTurnFinishedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FastPageTurnFinishedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 0

    .line 2291
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FastPageTurnFinishedListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V
    .locals 0

    .line 2291
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$FastPageTurnFinishedListener;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    return-void
.end method


# virtual methods
.method public showNavigateBackButton(Ljava/lang/String;I)V
    .locals 4

    .line 2296
    invoke-static {p1}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v0

    .line 2297
    iget-object v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FastPageTurnFinishedListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lde/telekom/epub/dom/LocationFactory;->createLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object v1

    if-eqz v0, :cond_4

    if-eqz v1, :cond_4

    .line 2299
    invoke-interface {v0, v1}, Lde/telekom/epub/dom/interfaces/Location;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result v2

    const/4 v3, -0x2

    if-eq v2, v3, :cond_2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    const/4 v3, 0x3

    if-eq v2, v3, :cond_1

    .line 2313
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FastPageTurnFinishedListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->getCurrentPageNumber()I

    move-result v2

    sub-int v2, p2, v2

    if-lez v2, :cond_0

    .line 2315
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FastPageTurnFinishedListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v2, p1, p2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showForwardToFastpageTurn(Ljava/lang/String;I)V

    goto :goto_0

    :cond_0
    if-gez v2, :cond_3

    .line 2317
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FastPageTurnFinishedListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v2, p1, p2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showBackToFastpageTurn(Ljava/lang/String;I)V

    goto :goto_0

    .line 2308
    :cond_1
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FastPageTurnFinishedListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v2, p1, p2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showForwardToFastpageTurn(Ljava/lang/String;I)V

    goto :goto_0

    .line 2303
    :cond_2
    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$FastPageTurnFinishedListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-virtual {v2, p1, p2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->showBackToFastpageTurn(Ljava/lang/String;I)V

    .line 2321
    :cond_3
    :goto_0
    invoke-interface {v0}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    .line 2322
    invoke-interface {v1}, Lde/telekom/epub/dom/interfaces/Location;->release()V

    :cond_4
    return-void
.end method
