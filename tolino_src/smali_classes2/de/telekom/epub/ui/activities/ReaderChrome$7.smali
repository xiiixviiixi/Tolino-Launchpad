.class Lde/telekom/epub/ui/activities/ReaderChrome$7;
.super Ljava/lang/Object;
.source "ReaderChrome.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReaderChrome;->setup(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$7;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$7;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const-string v0, "viewer_page_navigation_menu_seekbar_area"

    const/16 v1, 0x8

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$600(Landroid/app/Activity;Ljava/lang/String;I)V

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$7;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->makeMenuInvisible()V

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$7;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleTOCButtonClick()V

    return-void
.end method
