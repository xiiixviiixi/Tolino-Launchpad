.class Lde/telekom/epub/ui/activities/ReaderChrome$11;
.super Ljava/lang/Object;
.source "ReaderChrome.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReaderChrome;->tuneFontDialog(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

.field final synthetic val$fd:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$11;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$11;->val$fd:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReaderChrome$11;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$11;->val$fd:Landroid/app/Dialog;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$1000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;)V

    return-void
.end method
