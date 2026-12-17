.class Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListElementClickListener;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/adapter/BookmarkListAdapter$OnBookmarkItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BookmarkListElementClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListElementClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 177
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListElementClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onItemClick(Ljava/lang/String;)V
    .locals 1

    .line 181
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListElementClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$000(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Lde/telekom/epub/ui/adapter/BookmarkListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/BookmarkListAdapter;->isEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 185
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListElementClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->hideContentList()V

    .line 186
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$BookmarkListElementClickListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->navigateToLocation(Ljava/lang/String;)V

    :cond_1
    return-void
.end method
