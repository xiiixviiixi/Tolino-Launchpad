.class Lde/telekom/epub/ui/activities/PDFViewerActivity$DogearClickListener;
.super Ljava/lang/Object;
.source "PDFViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PageView$OnDogearClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/PDFViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DogearClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;Lde/telekom/epub/ui/activities/PDFViewerActivity$1;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/PDFViewerActivity$DogearClickListener;-><init>(Lde/telekom/epub/ui/activities/PDFViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(DZ)V
    .locals 1

    .line 70
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->deliverable:Lde/telekom/epub/business/beans/BeanDeliverable;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz v0, :cond_1

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/PDFViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-interface {v0, p1, p2}, Lde/telekom/epub/dom/interfaces/Document;->getLocationFromPagePosition(D)Lde/telekom/epub/dom/interfaces/Location;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 73
    iget-object p2, p0, Lde/telekom/epub/ui/activities/PDFViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/PDFViewerActivity;

    invoke-static {p2, p1, p3}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$000(Lde/telekom/epub/ui/activities/PDFViewerActivity;Lde/telekom/epub/dom/interfaces/Location;Z)V

    goto :goto_0

    .line 75
    :cond_0
    invoke-static {}, Lde/telekom/epub/ui/activities/PDFViewerActivity;->access$100()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Could not get current location!"

    invoke-static {p1, p2}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
