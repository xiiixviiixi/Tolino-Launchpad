.class Lde/telekom/epub/ui/activities/EpubViewerActivity$1;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/EpubView$OnRedrawEpubView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 0

    .line 1400
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRedrawFinished()V
    .locals 3

    .line 1405
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->checkForDogEarsOnPages(D)V

    return-void
.end method
