.class Lde/telekom/epub/ui/activities/TxtViewerActivity$1;
.super Ljava/lang/Object;
.source "TxtViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/TxtViewerActivity;->initViews(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;)V
    .locals 0

    .line 445
    iput-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOutOfMemoryErrorOccurred()V
    .locals 2

    .line 449
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$1;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/TxtViewerActivity$1$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/TxtViewerActivity$1$1;-><init>(Lde/telekom/epub/ui/activities/TxtViewerActivity$1;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
