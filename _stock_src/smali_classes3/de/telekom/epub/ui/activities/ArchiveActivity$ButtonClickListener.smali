.class Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;
.super Ljava/lang/Object;
.source "ArchiveActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/ArchiveActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/ArchiveActivity;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/ArchiveActivity;Lde/telekom/epub/ui/activities/ArchiveActivity$1;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/ArchiveActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 54
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$000(Lde/telekom/epub/ui/activities/ArchiveActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->finish()V

    goto/16 :goto_2

    .line 56
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$100(Lde/telekom/epub/ui/activities/ArchiveActivity;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 57
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefApplicationViewMode()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    const/4 v0, 0x1

    .line 64
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->onViewModeChanged(I)V

    goto/16 :goto_2

    .line 65
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$200(Lde/telekom/epub/ui/activities/ArchiveActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 66
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 67
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    .line 68
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 69
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 70
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const-string v0, "de.telekom.epub.intent.EXTRA_READY_TO_DELETE_LIST"

    .line 72
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 73
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$300(Lde/telekom/epub/ui/activities/ArchiveActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 74
    :goto_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$300(Lde/telekom/epub/ui/activities/ArchiveActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_4

    .line 75
    iget-object v1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->access$300(Lde/telekom/epub/ui/activities/ArchiveActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDeliverable;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDeliverable;->getDeliverableId()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    const-string v1, "de.telekom.epub.intent.EXTRA_ARCHIV_CONTENT_LIST"

    .line 77
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 78
    iget-object v0, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    const/4 v1, -0x1

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->setResult(ILandroid/content/Intent;)V

    .line 79
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ArchiveActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/ArchiveActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ArchiveActivity;->finish()V

    :cond_5
    :goto_2
    return-void
.end method
