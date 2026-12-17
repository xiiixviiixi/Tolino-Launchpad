.class Lde/telekom/epub/ui/activities/BasicViewerActivity$DogEarControlListener;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/controller/ControllerDogears$DogearControlEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DogEarControlListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
    .locals 0

    .line 431
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DogEarControlListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Lde/telekom/epub/ui/activities/BasicViewerActivity$1;)V
    .locals 0

    .line 431
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicViewerActivity$DogEarControlListener;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onDogearAdded(Lde/telekom/epub/business/beans/BeanDogear;)V
    .locals 2

    .line 438
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DogEarControlListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V

    return-void
.end method

.method public onDogearRemoved(Lde/telekom/epub/business/beans/BeanDogear;)V
    .locals 2

    .line 447
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DogEarControlListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->hasDogearOnCurrentPage()Z

    move-result v0

    if-nez v0, :cond_0

    .line 448
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$DogEarControlListener;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;Z)V

    :cond_0
    return-void
.end method
