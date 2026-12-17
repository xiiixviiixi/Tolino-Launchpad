.class Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SelectboxAllCheckedChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V
    .locals 0

    .line 459
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/activities/BasicContentActivity$1;)V
    .locals 0

    .line 459
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;-><init>(Lde/telekom/epub/ui/activities/BasicContentActivity;)V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 464
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->selectAllItems()V

    goto :goto_0

    .line 466
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicContentActivity;->deselectAllItems(Z)V

    .line 468
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$SelectboxAllCheckedChangeListener;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity;->setReadyButtonEnableState()V

    return-void
.end method
