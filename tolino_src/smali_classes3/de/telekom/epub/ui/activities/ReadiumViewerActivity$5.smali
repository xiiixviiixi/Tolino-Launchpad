.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$5;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/lcp/care/LCPReadiumContentProtection$LicenseStateUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->handleLicenseStateUpdate(ZZ)V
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

    .line 523
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$5;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLicenseStateUpdateFailed()V
    .locals 2

    .line 536
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$5;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const v1, 0x7f0e0352

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onLicenseStateUpdateNotAllowed()V
    .locals 2

    .line 531
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$5;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    const v1, 0x7f0e0350

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$300(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Ljava/lang/String;)V

    return-void
.end method

.method public onLicenseStateUpdateSuccess()V
    .locals 1

    .line 526
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$5;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$400(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)V

    return-void
.end method
