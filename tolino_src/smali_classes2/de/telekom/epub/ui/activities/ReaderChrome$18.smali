.class Lde/telekom/epub/ui/activities/ReaderChrome$18;
.super Ljava/lang/Object;
.source "ReaderChrome.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReaderChrome;->toggleRotation(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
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

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$18;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$18;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$1400(Landroid/app/Activity;)V

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$18;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$1700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method
