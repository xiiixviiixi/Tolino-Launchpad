.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$2;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->onNormalClickEvent(Ljava/lang/String;Ljava/lang/String;)V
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

    .line 2436
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$2;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2439
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface$2;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$EpubInterface;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->toggleMenusVisibility()V

    return-void
.end method
