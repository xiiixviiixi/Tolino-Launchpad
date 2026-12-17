.class Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;
.super Ljava/lang/Object;
.source "ReadiumViewerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

.field final synthetic val$visible:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;Z)V
    .locals 0

    .line 1360
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;->val$visible:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/widget/ImageView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
