.class Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;
.super Ljava/lang/Object;
.source "CollectionsListAdapter.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/CollectionsListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CheckedChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;Lde/telekom/epub/ui/adapter/CollectionsListAdapter$1;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;-><init>(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;)V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 5

    .line 40
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanCollections;

    if-eqz p1, :cond_3

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 48
    :goto_0
    iget-object v3, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-static {v3}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->access$000(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 49
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-static {v4}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->access$000(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/business/beans/BeanCollections;

    invoke-virtual {v4}, Lde/telekom/epub/business/beans/BeanCollections;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v1, 0x1

    move v0, v2

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz p2, :cond_2

    if-nez v1, :cond_3

    .line 57
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-static {p2}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->access$000(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    if-eqz v1, :cond_3

    .line 61
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->access$000(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 65
    :cond_3
    :goto_2
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->access$100(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;)Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 66
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->access$100(Lde/telekom/epub/ui/adapter/CollectionsListAdapter;)Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/CollectionsListAdapter;

    invoke-virtual {p2}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter;->areAllItemsSelected()Z

    move-result p2

    invoke-interface {p1, p2}, Lde/telekom/epub/ui/adapter/CollectionsListAdapter$OnCheckboxesChangeListener;->onCheckChanged(Z)V

    :cond_4
    return-void
.end method
