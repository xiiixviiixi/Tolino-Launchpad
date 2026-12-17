.class Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;
.super Ljava/lang/Object;
.source "DictionaryOverviewAdapter.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CheckedChangeListener"
.end annotation


# instance fields
.field private dictionary:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

.field final synthetic this$0:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;Lde/telekom/epub/business/beans/BeanDictionaryInfo;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;->dictionary:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 56
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;->dictionary:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    if-eqz p1, :cond_1

    if-eqz p2, :cond_0

    .line 58
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->access$000(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;->dictionary:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 59
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->access$000(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;->dictionary:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 62
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->access$000(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;->dictionary:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-interface {p1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 65
    :cond_1
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->access$100(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckboxesChangeListener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 66
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckedChangeListener;->this$0:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->access$100(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckboxesChangeListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$CheckboxesChangeListener;->onCheckChanged()V

    :cond_2
    return-void
.end method
