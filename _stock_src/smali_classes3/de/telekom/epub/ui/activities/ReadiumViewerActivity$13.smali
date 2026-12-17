.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$13;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleSdkError(Ljava/lang/String;Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V
    .locals 0

    .line 852
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$13;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public killActivity()V
    .locals 1

    .line 861
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$13;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->finish()V

    return-void
.end method

.method public showDialog(Landroid/app/Dialog;)V
    .locals 1

    .line 855
    invoke-static {}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->getInstance()Lde/telekom/epub/utils/QuicklyOpenedBookFaker;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/utils/QuicklyOpenedBookFaker;->deactivate()V

    .line 856
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method
