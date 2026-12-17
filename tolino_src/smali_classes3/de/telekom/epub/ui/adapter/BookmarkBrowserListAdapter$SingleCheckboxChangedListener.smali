.class Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$SingleCheckboxChangedListener;
.super Ljava/lang/Object;
.source "BookmarkBrowserListAdapter.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SingleCheckboxChangedListener"
.end annotation


# instance fields
.field private onCheckboxesChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

.field final synthetic this$0:Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$SingleCheckboxChangedListener;->this$0:Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$SingleCheckboxChangedListener;->onCheckboxesChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 37
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    .line 40
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$SingleCheckboxChangedListener;->this$0:Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    invoke-static {v1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->access$000(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 42
    :cond_0
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$SingleCheckboxChangedListener;->this$0:Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;

    invoke-static {v1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->access$000(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 45
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$SingleCheckboxChangedListener;->onCheckboxesChangeListener:Landroid/widget/CompoundButton$OnCheckedChangeListener;

    if-eqz v0, :cond_2

    .line 46
    invoke-interface {v0, p1, p2}, Landroid/widget/CompoundButton$OnCheckedChangeListener;->onCheckedChanged(Landroid/widget/CompoundButton;Z)V

    :cond_2
    return-void
.end method
