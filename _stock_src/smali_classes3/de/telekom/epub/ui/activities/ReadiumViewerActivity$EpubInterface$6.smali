.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$6;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->onContentLoaded()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;)V
    .locals 0

    .line 2604
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$6;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2607
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$6;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/high16 v1, 0x400000

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->showDialog(I)V

    .line 2608
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$6;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$5702(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)Z

    return-void
.end method
