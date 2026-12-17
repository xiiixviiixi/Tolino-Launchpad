.class public Lde/telekom/epub/business/parser/SyncInfoContentValues;
.super Ljava/lang/Object;
.source "SyncInfoContentValues.java"


# instance fields
.field private addBookmarks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private addCollections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private addComments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private addDogears:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private bookshelfRevision:Ljava/lang/String;

.field private removeBookmarks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private removeCollections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private removeComments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private removeDogears:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private replaceBookmarks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private replaceCollections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private replaceComments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field

.field private replaceDogears:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->bookshelfRevision:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAddBookmarks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 165
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addBookmarks:Ljava/util/List;

    return-object v0
.end method

.method public getAddCollections()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 161
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addCollections:Ljava/util/List;

    return-object v0
.end method

.method public getAddComments()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 169
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addComments:Ljava/util/List;

    return-object v0
.end method

.method public getAddDogears()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 173
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addDogears:Ljava/util/List;

    return-object v0
.end method

.method public getBookshelfRevision()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->bookshelfRevision:Ljava/lang/String;

    return-object v0
.end method

.method public getRemoveBookmarks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 189
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeBookmarks:Ljava/util/List;

    return-object v0
.end method

.method public getRemoveCollections()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 153
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeCollections:Ljava/util/List;

    return-object v0
.end method

.method public getRemoveComments()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 197
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeComments:Ljava/util/List;

    return-object v0
.end method

.method public getRemoveDogears()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 177
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeDogears:Ljava/util/List;

    return-object v0
.end method

.method public getReplaceBookmarks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 185
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceBookmarks:Ljava/util/List;

    return-object v0
.end method

.method public getReplaceCollections()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceCollections:Ljava/util/List;

    return-object v0
.end method

.method public getReplaceComments()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 193
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceComments:Ljava/util/List;

    return-object v0
.end method

.method public getReplaceDogears()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/ContentValues;",
            ">;"
        }
    .end annotation

    .line 181
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceDogears:Ljava/util/List;

    return-object v0
.end method

.method public putAddBookmark(Landroid/content/ContentValues;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 46
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addBookmarks:Ljava/util/List;

    if-nez v0, :cond_0

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addBookmarks:Ljava/util/List;

    .line 49
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addBookmarks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public putAddCollection(Landroid/content/ContentValues;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 127
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addCollections:Ljava/util/List;

    if-nez v0, :cond_0

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addCollections:Ljava/util/List;

    .line 130
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addCollections:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public putAddComment(Landroid/content/ContentValues;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 100
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addComments:Ljava/util/List;

    if-nez v0, :cond_0

    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addComments:Ljava/util/List;

    .line 103
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addComments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public putAddDogear(Landroid/content/ContentValues;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 73
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addDogears:Ljava/util/List;

    if-nez v0, :cond_0

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addDogears:Ljava/util/List;

    .line 76
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->addDogears:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public putRemoveBookmark(Landroid/content/ContentValues;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 64
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeBookmarks:Ljava/util/List;

    if-nez v0, :cond_0

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeBookmarks:Ljava/util/List;

    .line 67
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeBookmarks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public putRemoveCollection(Landroid/content/ContentValues;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 145
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeCollections:Ljava/util/List;

    if-nez v0, :cond_0

    .line 146
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeCollections:Ljava/util/List;

    .line 148
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeCollections:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public putRemoveComment(Landroid/content/ContentValues;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 118
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeComments:Ljava/util/List;

    if-nez v0, :cond_0

    .line 119
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeComments:Ljava/util/List;

    .line 121
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeComments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public putRemoveDogear(Landroid/content/ContentValues;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 91
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeDogears:Ljava/util/List;

    if-nez v0, :cond_0

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeDogears:Ljava/util/List;

    .line 94
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->removeDogears:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public putReplaceBookmark(Landroid/content/ContentValues;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 55
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceBookmarks:Ljava/util/List;

    if-nez v0, :cond_0

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceBookmarks:Ljava/util/List;

    .line 58
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceBookmarks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public putReplaceCollection(Landroid/content/ContentValues;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 136
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceCollections:Ljava/util/List;

    if-nez v0, :cond_0

    .line 137
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceCollections:Ljava/util/List;

    .line 139
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceCollections:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public putReplaceComment(Landroid/content/ContentValues;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 109
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceComments:Ljava/util/List;

    if-nez v0, :cond_0

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceComments:Ljava/util/List;

    .line 112
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceComments:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public putReplaceDogear(Landroid/content/ContentValues;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 82
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceDogears:Ljava/util/List;

    if-nez v0, :cond_0

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceDogears:Ljava/util/List;

    .line 85
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->replaceDogears:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void
.end method

.method public setBookshelfRevision(Ljava/lang/String;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lde/telekom/epub/business/parser/SyncInfoContentValues;->bookshelfRevision:Ljava/lang/String;

    return-void
.end method
