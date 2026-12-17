.class Lde/telekom/epub/ui/activities/ReaderChrome$15;
.super Landroid/content/BroadcastReceiver;
.source "ReaderChrome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReaderChrome;->registerStatus(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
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

    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$15;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReaderChrome$15;->val$a:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/ReaderChrome;->access$1400(Landroid/app/Activity;)V

    return-void
.end method
