.class Lde/telekom/epub/ui/activities/ReaderChrome$9;
.super Ljava/lang/Object;
.source "ReaderChrome.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReaderChrome;->attachMenuDismiss(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Landroid/app/Dialog;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

.field final synthetic val$menuName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$9;->val$menuName:Ljava/lang/String;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/ReaderChrome$9;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$9;->val$menuName:Ljava/lang/String;

    invoke-static {}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$800()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$9;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$900(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    :cond_0
    return-void
.end method
