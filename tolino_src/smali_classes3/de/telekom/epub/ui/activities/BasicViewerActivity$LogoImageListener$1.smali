.class Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$1;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;)V
    .locals 0

    .line 502
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 506
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;->access$600(Lde/telekom/epub/ui/activities/BasicViewerActivity$LogoImageListener;)Landroid/widget/ImageView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
