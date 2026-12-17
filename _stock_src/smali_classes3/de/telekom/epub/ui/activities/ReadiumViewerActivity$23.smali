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

    .line 1363
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1700(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1364
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_1

    .line 1366
    :cond_0
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;->val$visible:Z

    if-eqz v0, :cond_1

    .line 1367
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearShown:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 1369
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/widget/ImageView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->dogearHidden:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1371
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ReadiumViewerActivity$23;->this$0:Lde/telekom/epub/ui/activities/ReadiumViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ReadiumViewerActivity;->access$1800(Lde/telekom/epub/ui/activities/ReadiumViewerActivity;)Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_1
    return-void
.end method
