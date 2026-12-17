.class Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$1;
.super Ljava/lang/Object;
.source "DictionaryOverviewAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

.field final synthetic val$dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

.field final synthetic val$viewHolder:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;Lde/telekom/epub/business/beans/BeanDictionaryInfo;Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$1;->val$dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    iput-object p3, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$1;->val$viewHolder:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 222
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->access$800(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 223
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$1;->this$0:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->access$000(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$1;->val$dictionaryInfo:Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 224
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$1;->val$viewHolder:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$400(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/CheckBox;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    goto :goto_0

    .line 226
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$1;->val$viewHolder:Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;

    invoke-static {p1}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;->access$400(Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter$DictionaryResultRowHolder;)Landroid/widget/CheckBox;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_1
    :goto_0
    return-void
.end method
