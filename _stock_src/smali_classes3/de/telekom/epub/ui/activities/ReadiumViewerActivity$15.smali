.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$15;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleLcpLicenseNotStartedError()V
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

    .line 905
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$15;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 908
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 909
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$15;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->finish()V

    return-void
.end method
