.class Lde/telekom/epub/ui/activities/BasicViewerActivity$TocListElementClickListener;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TocListElementClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 1151
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$TocListElementClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 1151
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$TocListElementClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onItemClick(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 1156
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$TocListElementClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->hideContentList()V

    .line 1157
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$TocListElementClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToLocation(Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method
