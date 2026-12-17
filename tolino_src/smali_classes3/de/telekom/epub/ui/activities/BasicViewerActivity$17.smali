.class Lde/telekom/epub/ui/activities/BasicViewerActivity$17;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->onWebviewLoadingComplete()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field final synthetic val$tocEntries:Ljava/util/List;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Ljava/util/List;)V
    .locals 0

    .line 2445
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;->val$tocEntries:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 2448
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;->val$tocEntries:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2449
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    new-instance v8, Lde/telekom/epub/ui/adapter/TocListAdapter;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;->val$tocEntries:Ljava/util/List;

    const/4 v5, 0x0

    new-instance v6, Lde/telekom/epub/ui/activities/BasicViewerActivity$TocListElementClickListener;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v7, 0x0

    invoke-direct {v6, v1, v7}, Lde/telekom/epub/ui/activities/BasicViewerActivity$TocListElementClickListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V

    iget-object v1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    .line 2450
    invoke-static {v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$300(Lde/telekom/epub/ui/activities/BasicViewerActivity;)Z

    move-result v7

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lde/telekom/epub/ui/adapter/TocListAdapter;-><init>(Landroid/content/Context;Landroid/view/LayoutInflater;Ljava/util/List;Lde/telekom/epub/dom/interfaces/Document;Lde/telekom/epub/ui/adapter/TocListAdapter$OnTocItemClickListener;Z)V

    .line 2449
    invoke-static {v0, v8}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$3202(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/adapter/TocListAdapter;)Lde/telekom/epub/ui/adapter/TocListAdapter;

    .line 2451
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setTOCEnabled(Z)V

    .line 2452
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$6700(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    goto :goto_0

    .line 2454
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$17;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->setTOCEnabled(Z)V

    :goto_0
    return-void
.end method
