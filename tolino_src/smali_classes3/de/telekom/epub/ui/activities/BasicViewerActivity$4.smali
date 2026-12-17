.class Lde/telekom/epub/ui/activities/BasicViewerActivity$4;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->initMainMenuViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 1893
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1897
    invoke-static {}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->access$6100()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Detected back button press in Reader, finishing Reading Activity now"

    invoke-static {p1, v0}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logStart(Ljava/lang/String;Ljava/lang/String;)V

    .line 1898
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->closeReader(Z)V

    return-void
.end method
