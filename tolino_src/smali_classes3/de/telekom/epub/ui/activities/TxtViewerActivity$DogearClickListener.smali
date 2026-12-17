.class Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;
.super Ljava/lang/Object;
.source "TxtViewerActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/TxtViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DogearClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;Lde/telekom/epub/ui/activities/TxtViewerActivity$1;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;-><init>(Lde/telekom/epub/ui/activities/TxtViewerActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 67
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/TxtView;->getPageStartPosition()I

    move-result p1

    .line 68
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getPageEndPosition()I

    move-result v0

    .line 69
    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/TxtViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {v1, p1, v0}, Lde/telekom/epub/ui/controller/ControllerDogears;->existsDogearBetween(II)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 71
    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/TxtViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    invoke-virtual {v1, p1, v0}, Lde/telekom/epub/ui/controller/ControllerDogears;->deleteAllDogearsBetween(II)V

    goto :goto_0

    .line 74
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/TxtViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->getCurrentPageLocation()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/TxtViewerActivity;->access$000(Lde/telekom/epub/ui/activities/TxtViewerActivity;)Lde/telekom/epub/ui/views/TxtView;

    move-result-object v1

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TxtView;->getCurrentPageText()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/TxtViewerActivity$DogearClickListener;->this$0:Lde/telekom/epub/ui/activities/TxtViewerActivity;

    invoke-virtual {p1, v0, v1, v2}, Lde/telekom/epub/ui/controller/ControllerDogears;->addDogearAsync(Ljava/lang/String;Ljava/lang/String;Lde/telekom/epub/ui/activities/BasicViewerActivity;)V

    :goto_0
    return-void
.end method
