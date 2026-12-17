.class Lde/telekom/epub/ui/activities/ReaderChrome$3;
.super Ljava/lang/Object;
.source "ReaderChrome.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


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

.field final synthetic val$fb:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$3;->val$fb:Landroid/view/View;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$3;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    invoke-static {}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$100()Landroid/view/View;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$3;->val$fb:Landroid/view/View;

    if-ne p1, p2, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$3;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$200(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/view/View;)V

    :cond_0
    return-void
.end method
