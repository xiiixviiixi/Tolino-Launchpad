.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3$1;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;->onDecryptionSuccessfulyFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;)V
    .locals 0

    .line 387
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3$1;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "wingwing"

    const-string v1, "is this the correct before open ?"

    .line 390
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3$1;->this$1:Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$3;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$000(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;[B[B)Z

    return-void
.end method
