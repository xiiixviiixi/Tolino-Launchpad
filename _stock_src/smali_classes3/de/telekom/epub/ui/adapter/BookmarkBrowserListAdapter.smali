.class public Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;
.super Landroid/widget/BaseAdapter;
.source "BookmarkBrowserListAdapter.java"

# interfaces
.implements Landroid/widget/ListAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;,
        Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$SingleCheckboxChangedListener;
    }
.end annotation


# instance fields
.field private bookmarksBrowser:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
            ">;"
        }
    .end annotation
.end field

.field private bookmarksToDelete:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
            ">;"
        }
    .end annotation
.end field

.field private final checkedChangeListener:Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$SingleCheckboxChangedListener;

.field private final inflater:Landroid/view/LayoutInflater;

.field private isCheckBoxMode:Z

.field private isEditMode:Z


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
            ">;",
            "Landroid/widget/CompoundButton$OnCheckedChangeListener;",
            ")V"
        }
    .end annotation

    .line 77
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 v0, 0x0

    .line 62
    iput-boolean v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isCheckBoxMode:Z

    .line 63
    iput-boolean v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isEditMode:Z

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksToDelete:Ljava/util/List;

    if-nez p2, :cond_0

    .line 79
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    if-eqz p1, :cond_1

    .line 84
    iput-object p2, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksBrowser:Ljava/util/List;

    .line 85
    invoke-virtual {p1}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->inflater:Landroid/view/LayoutInflater;

    .line 86
    new-instance p1, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$SingleCheckboxChangedListener;

    invoke-direct {p1, p0, p3}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$SingleCheckboxChangedListener;-><init>(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->checkedChangeListener:Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$SingleCheckboxChangedListener;

    return-void

    .line 82
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "context can\'t be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;)Ljava/util/List;
    .locals 0

    .line 23
    iget-object p0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksToDelete:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public areAllItemsSelected()Z
    .locals 2

    .line 96
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksToDelete:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksBrowser:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public deselectAllItems()V
    .locals 1

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksToDelete:Ljava/util/List;

    return-void
.end method

.method public enableDeleteMode()V
    .locals 1

    const/4 v0, 0x1

    .line 224
    iput-boolean v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isCheckBoxMode:Z

    .line 225
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public enableEditMode()V
    .locals 1

    const/4 v0, 0x1

    .line 230
    iput-boolean v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isEditMode:Z

    .line 231
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public getBookmarksToDelete()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
            ">;"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksToDelete:Ljava/util/List;

    return-object v0
.end method

.method public getCount()I
    .locals 1

    .line 110
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksBrowser:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 121
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksBrowser:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getSelectedItemCount()I
    .locals 1

    .line 135
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksToDelete:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    const/4 p3, 0x0

    if-nez p2, :cond_0

    .line 143
    iget-object p2, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->inflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0b0042

    invoke-virtual {p2, v0, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 144
    new-instance v0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;

    invoke-direct {v0, p3}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;-><init>(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$1;)V

    const v1, 0x7f08014a

    .line 145
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$202(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v1, 0x7f08014c

    .line 146
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$302(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;Landroid/widget/TextView;)Landroid/widget/TextView;

    const v1, 0x7f080148

    .line 147
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$402(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;Landroid/widget/CheckBox;)Landroid/widget/CheckBox;

    const v1, 0x7f080149

    .line 149
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 148
    invoke-static {v0, v1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$502(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;Landroid/view/View;)Landroid/view/View;

    const v1, 0x7f08014b

    .line 151
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 150
    invoke-static {v0, v1}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$602(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;Landroid/view/View;)Landroid/view/View;

    .line 152
    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 154
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;

    .line 156
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksBrowser:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;

    .line 157
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$400(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/CheckBox;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 158
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$400(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/CheckBox;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 159
    iget-boolean p3, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isCheckBoxMode:Z

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p3, :cond_1

    .line 160
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$400(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/CheckBox;

    move-result-object p3

    iget-object v3, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->checkedChangeListener:Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$SingleCheckboxChangedListener;

    invoke-virtual {p3, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 161
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$400(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/CheckBox;

    move-result-object p3

    invoke-virtual {p3, v1}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 162
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$400(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/CheckBox;

    move-result-object p3

    iget-object v3, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksToDelete:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p3, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 163
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$400(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/CheckBox;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    goto :goto_1

    .line 165
    :cond_1
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$400(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/CheckBox;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 167
    :goto_1
    iget-boolean p3, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isEditMode:Z

    if-eqz p3, :cond_2

    .line 168
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$500(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    .line 170
    :cond_2
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$500(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 172
    :goto_2
    iget-boolean p3, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isCheckBoxMode:Z

    if-nez p3, :cond_4

    iget-boolean p3, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isEditMode:Z

    if-eqz p3, :cond_3

    goto :goto_3

    .line 175
    :cond_3
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$600(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4

    .line 173
    :cond_4
    :goto_3
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$600(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/view/View;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 178
    :goto_4
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getTitle()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_6

    .line 179
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_5

    .line 182
    :cond_5
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$200(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$200(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_6

    .line 180
    :cond_6
    :goto_5
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$200(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 185
    :goto_6
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanBookmarkBrowser;->getUrl()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    const-string p1, ""

    .line 189
    :cond_7
    invoke-static {v0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;->access$300(Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter$BookmarkBrowserRowHolder;)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public isDeletionMode()Z
    .locals 1

    .line 236
    iget-boolean v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isCheckBoxMode:Z

    return v0
.end method

.method public isDeletionOrEditMode()Z
    .locals 1

    .line 219
    iget-boolean v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isCheckBoxMode:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isEditMode:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public resetDeletionOrEditMode()V
    .locals 1

    const/4 v0, 0x0

    .line 251
    iput-boolean v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isEditMode:Z

    .line 252
    iput-boolean v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->isCheckBoxMode:Z

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksToDelete:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 254
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public selectAllItems()V
    .locals 2

    .line 198
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksToDelete:Ljava/util/List;

    .line 199
    iget-object v1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksBrowser:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public toogleBookmarkSelection(Lde/telekom/epub/business/beans/BeanBookmarkBrowser;)V
    .locals 1

    .line 241
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksToDelete:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 242
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksToDelete:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 244
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksToDelete:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    :goto_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public updateContentList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanBookmarkBrowser;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 211
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 213
    :cond_0
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->bookmarksBrowser:Ljava/util/List;

    .line 214
    invoke-virtual {p0}, Lde/telekom/epub/ui/adapter/BookmarkBrowserListAdapter;->notifyDataSetChanged()V

    return-void
.end method
