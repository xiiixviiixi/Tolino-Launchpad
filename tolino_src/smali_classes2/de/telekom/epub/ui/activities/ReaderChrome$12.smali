.class Lde/telekom/epub/ui/activities/ReaderChrome$12;
.super Ljava/lang/Object;
.source "ReaderChrome.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReaderChrome;->activateMenu(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

.field final synthetic val$fb:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$12;->val$fb:Landroid/view/View;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$12;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    invoke-static {}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$100()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$12;->val$fb:Landroid/view/View;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$12;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/view/View;)V

    :cond_0
    return-void
.end method
