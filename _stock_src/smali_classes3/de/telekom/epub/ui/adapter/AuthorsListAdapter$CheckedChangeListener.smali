.class Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;
.super Ljava/lang/Object;
.source "AuthorsListAdapter.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/AuthorsListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CheckedChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;Lde/telekom/epub/ui/adapter/AuthorsListAdapter$1;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;-><init>(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 49
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanAuthor;

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 52
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-static {p2}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->access$000(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 53
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-static {p2}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->access$000(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 56
    :cond_0
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-static {p2}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->access$000(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 59
    :cond_1
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->access$100(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckboxChangeListener;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 60
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->access$000(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget-object p2, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-static {p2}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->access$200(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ne p1, p2, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 61
    :goto_1
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/AuthorsListAdapter;

    invoke-static {p2}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter;->access$100(Lde/telekom/epub/ui/adapter/AuthorsListAdapter;)Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckboxChangeListener;

    move-result-object p2

    invoke-interface {p2, p1}, Lde/telekom/epub/ui/adapter/AuthorsListAdapter$CheckboxChangeListener;->onCheckChanged(Z)V

    :cond_3
    return-void
.end method
