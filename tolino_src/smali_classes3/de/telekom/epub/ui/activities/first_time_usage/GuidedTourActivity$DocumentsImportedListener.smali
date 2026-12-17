.class Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$DocumentsImportedListener;
.super Lde/telekom/epub/business/listener/BusinessBaseProgressListener;
.source "GuidedTourActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DocumentsImportedListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lde/telekom/epub/business/listener/BusinessBaseProgressListener<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$DocumentsImportedListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-direct {p0}, Lde/telekom/epub/business/listener/BusinessBaseProgressListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$1;)V
    .locals 0

    .line 79
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$DocumentsImportedListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 0

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 0

    .line 89
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    .line 90
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$DocumentsImportedListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->access$100(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V

    return-void
.end method

.method public onCallFinished(Ljava/lang/Boolean;)V
    .locals 0

    .line 96
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$DocumentsImportedListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->access$100(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 79
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$DocumentsImportedListener;->onCallFinished(Ljava/lang/Boolean;)V

    return-void
.end method

.method public onProgressChanged()V
    .locals 0

    return-void
.end method
