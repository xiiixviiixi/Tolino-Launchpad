.class Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListenerImplementation;
.super Ljava/lang/Object;
.source "TxtViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/TxtView$TxtViewListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/TxtViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TxtViewerListenerImplementation"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;)V
    .locals 0

    .line 210
    iput-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListenerImplementation;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;Lde/telekom/epub/ui/activities/TxtViewerActivity$1;)V
    .locals 0

    .line 210
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListenerImplementation;-><init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onDocumentLoadingFinished()V
    .locals 1

    .line 214
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListenerImplementation;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->initPageSlider()V

    .line 215
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListenerImplementation;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->hideProgressDialog()V

    return-void
.end method

.method public onDocumentLoadingStarts()V
    .locals 3

    .line 221
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListenerImplementation;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->showProgressDialog(ZZ)V

    return-void
.end method

.method public onPageChanged(I)V
    .locals 4

    .line 227
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListenerImplementation;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$100(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;

    move-result-object v0

    int-to-double v1, p1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity$PageChangeListener;->onPageChanged(DZ)V

    .line 228
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$TxtViewerListenerImplementation;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$200(Lde/telekom/epub/ui/activities/TxtViewerActivity;I)V

    return-void
.end method
