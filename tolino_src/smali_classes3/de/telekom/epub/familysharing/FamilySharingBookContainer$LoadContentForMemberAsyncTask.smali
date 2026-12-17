.class Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;
.super Landroid/os/AsyncTask;
.source "FamilySharingBookContainer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/familysharing/FamilySharingBookContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LoadContentForMemberAsyncTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/util/List<",
        "Lde/telekom/epub/business/beans/BeanDeliverable;",
        ">;>;"
    }
.end annotation


# instance fields
.field private currentOrderBy:Lde/telekom/epub/utils/OrderBy;

.field private receiverId:Ljava/lang/String;

.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingBookContainer;


# direct methods
.method public constructor <init>(Lde/telekom/epub/familysharing/FamilySharingBookContainer;Ljava/lang/String;)V
    .locals 0

    .line 195
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->this$0:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 192
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefSortingOption()Lde/telekom/epub/utils/OrderBy;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    .line 196
    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->receiverId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 191
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->doInBackground([Ljava/lang/Void;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Void;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;"
        }
    .end annotation

    .line 201
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 202
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->receiverId:Ljava/lang/String;

    invoke-static {p1}, Lde/telekom/epub/business/DataFacade;->getFamilyShareableDeliverablesFor(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected onCancelled()V
    .locals 2

    .line 207
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->this$0:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->access$102(Lde/telekom/epub/familysharing/FamilySharingBookContainer;Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;)Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;

    .line 208
    invoke-super {p0}, Landroid/os/AsyncTask;->onCancelled()V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 191
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->onPostExecute(Ljava/util/List;)V

    return-void
.end method

.method protected onPostExecute(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ">;)V"
        }
    .end annotation

    .line 213
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->this$0:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    invoke-static {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->access$200(Lde/telekom/epub/familysharing/FamilySharingBookContainer;Ljava/util/List;)V

    .line 214
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->AUTHOR:Lde/telekom/epub/utils/OrderBy;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->currentOrderBy:Lde/telekom/epub/utils/OrderBy;

    sget-object v1, Lde/telekom/epub/utils/OrderBy;->TITLE:Lde/telekom/epub/utils/OrderBy;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 217
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->this$0:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->access$300(Lde/telekom/epub/familysharing/FamilySharingBookContainer;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->showGotoPageButton()V

    goto :goto_1

    .line 215
    :cond_1
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->this$0:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->access$300(Lde/telekom/epub/familysharing/FamilySharingBookContainer;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/PagingView;->showLetterBar()V

    .line 219
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;->this$0:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->access$102(Lde/telekom/epub/familysharing/FamilySharingBookContainer;Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;)Lde/telekom/epub/familysharing/FamilySharingBookContainer$LoadContentForMemberAsyncTask;

    .line 221
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
