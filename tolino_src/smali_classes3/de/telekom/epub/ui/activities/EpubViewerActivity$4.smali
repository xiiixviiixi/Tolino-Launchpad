.class Lde/telekom/epub/ui/activities/EpubViewerActivity$4;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;->setCurrrentScreenAndChangeFont(Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

.field final synthetic val$fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

.field final synthetic val$isDrawingCacheEnabled:Z

.field final synthetic val$reopenDocument:Z

.field final synthetic val$screenLocation:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;ZLjava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V
    .locals 0

    .line 1730
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->val$isDrawingCacheEnabled:Z

    iput-object p3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->val$screenLocation:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->val$fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    iput-boolean p5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->val$reopenDocument:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 1734
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setVisibility(I)V

    .line 1735
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->val$isDrawingCacheEnabled:Z

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/EpubView;->setDrawingCacheEnabled(Z)V

    .line 1736
    iget-object v0, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$300(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1737
    new-instance v0, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object v3, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->val$screenLocation:Ljava/lang/String;

    iget-object v4, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->val$fontSettings:Lde/telekom/epub/ui/utils/DocumentFontSettings;

    iget-boolean v5, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$4;->val$reopenDocument:Z

    invoke-direct {v0, v2, v3, v4, v5}, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Ljava/lang/String;Lde/telekom/epub/ui/utils/DocumentFontSettings;Z)V

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$ChangeFontAsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method
