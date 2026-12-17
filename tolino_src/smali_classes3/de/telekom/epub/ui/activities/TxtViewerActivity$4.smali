.class Lde/telekom/epub/ui/activities/TxtViewerActivity$4;
.super Ljava/lang/Object;
.source "TxtViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/TxtViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;Z)V
    .locals 0

    .line 819
    iput-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$4;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 823
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$4;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$900(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Landroid/widget/ImageView;

    move-result-object v0

    iget-boolean v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$4;->val$visible:Z

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setSelected(Z)V

    return-void
.end method
