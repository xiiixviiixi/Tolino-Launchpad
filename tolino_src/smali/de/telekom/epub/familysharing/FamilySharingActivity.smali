.class public Lde/telekom/epub/familysharing/FamilySharingActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "FamilySharingActivity.java"

# interfaces
.implements Lde/telekom/epub/familysharing/IFamilySharingActivity;


# instance fields
.field private applicationLabel:Lde/telekom/epub/ui/views/TelekomTextView;

.field private bookContainerController:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

.field private contentView:Landroid/widget/LinearLayout;

.field private familyMembersListView:Landroid/widget/LinearLayout;

.field private presenter:Lde/telekom/epub/familysharing/FamilySharingPresenter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/familysharing/FamilySharingActivity;)Lde/telekom/epub/familysharing/FamilySharingPresenter;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->presenter:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    return-object p0
.end method

.method static synthetic access$100(Lde/telekom/epub/familysharing/FamilySharingActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 34
    iget-object p0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->familyMembersListView:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$200(Lde/telekom/epub/familysharing/FamilySharingActivity;Ljava/lang/Throwable;)I
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getErrorMessage(Ljava/lang/Throwable;)I

    move-result p0

    return p0
.end method

.method private addFamilyMembersToList(Ljava/util/List;Landroid/view/View;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    const v0, 0x7f0802ae

    .line 91
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->familyMembersListView:Landroid/widget/LinearLayout;

    .line 92
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/business/models/familysharing/MemberData;

    .line 93
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0097

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0802b8

    .line 94
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 95
    iget-object v3, p2, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x1

    .line 96
    invoke-virtual {v1, v2, v3}, Lde/telekom/epub/ui/views/TelekomTextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const v1, 0x7f0802c0

    .line 97
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 98
    iget-object v2, p2, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0802c8

    .line 99
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/shamanland/fonticon/FontIconView;

    const v2, 0x7f0e02e2

    .line 100
    invoke-virtual {p0, v2}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/shamanland/fonticon/FontIconView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingActivity$2;

    invoke-direct {v1, p0, p2}, Lde/telekom/epub/familysharing/FamilySharingActivity$2;-><init>(Lde/telekom/epub/familysharing/FamilySharingActivity;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    iget-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->familyMembersListView:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private fillShareLabel(Lde/telekom/epub/business/models/familysharing/MemberData;Landroid/widget/LinearLayout;)V
    .locals 6

    const v0, 0x7f0802b1

    .line 128
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lde/telekom/epub/ui/views/TelekomTextView;

    if-eqz p1, :cond_0

    .line 130
    iget-object v0, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 131
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->applicationLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0e0220

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    iget-object v4, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {p0, v1, v3}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0e021f

    new-array v1, v2, [Ljava/lang/Object;

    .line 132
    iget-object p1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    aput-object p1, v1, v5

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 134
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->applicationLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    const v0, 0x7f0e021e

    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0e021d

    .line 135
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private getErrorMessage(Ljava/lang/Throwable;)I
    .locals 1

    .line 214
    :try_start_0
    throw p1
    :try_end_0
    .catch Lde/telekom/epub/business/exceptions/BackendResponseException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p1

    .line 233
    invoke-static {p1}, Lde/telekom/epub/application/exception/LogUtils;->logError(Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_0
    move-exception p1

    .line 216
    invoke-virtual {p1}, Lde/telekom/epub/business/exceptions/BackendResponseException;->getErrorMessage()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "validation.constraints.initiator-not-found"

    .line 217
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p1, 0x7f0e0262

    return p1

    :cond_0
    const-string/jumbo v0, "validation.constraints.receiver-not-found"

    .line 219
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const p1, 0x7f0e0269

    return p1

    :cond_1
    const-string/jumbo v0, "validation.constraints.book-not-owned-by-sharer"

    .line 221
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const p1, 0x7f0e0260

    return p1

    :cond_2
    const-string/jumbo v0, "validation.constraints.not-allowed-to-be-shared-by-publisher"

    .line 223
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    const p1, 0x7f0e0267

    return p1

    :cond_3
    const-string/jumbo v0, "validation.constraints.receiver-already-has-book"

    .line 225
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    const p1, 0x7f0e0268

    return p1

    :cond_4
    const-string/jumbo v0, "validation.constraints.missing-handshake-original-owner"

    .line 227
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    const p1, 0x7f0e0264

    return p1

    :cond_5
    const-string/jumbo v0, "validation.constraints.sharer-not-found"

    .line 229
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6

    const p1, 0x7f0e026a

    return p1

    :cond_6
    :goto_0
    const p1, 0x7f0e026b

    return p1
.end method

.method private getMemberSelectionView(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)Landroid/view/View;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;Z)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 75
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0095

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0802a9

    .line 76
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 77
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const p1, 0x7f0802ac

    .line 78
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 79
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0802ab

    .line 80
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 81
    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p5, :cond_0

    const p1, 0x7f0802af

    .line 83
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/TelekomTextView;

    const p2, 0x7f0e0222

    .line 84
    invoke-virtual {p0, p2}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    :cond_0
    invoke-direct {p0, p4, v0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->addFamilyMembersToList(Ljava/util/List;Landroid/view/View;)V

    return-object v0
.end method

.method private getPagerSelectionView()Landroid/view/View;
    .locals 3

    .line 264
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b0094

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public enableFamilyMembersListView()V
    .locals 1

    .line 117
    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/FamilySharingActivity$3;-><init>(Lde/telekom/epub/familysharing/FamilySharingActivity;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected getRootViewId()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public initCommonViews()V
    .locals 2

    const v0, 0x7f0800ba

    .line 51
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 52
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingActivity$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/familysharing/FamilySharingActivity$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0800b9

    .line 59
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomTextView;

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->applicationLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    const v0, 0x7f0802aa

    .line 60
    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->contentView:Landroid/widget/LinearLayout;

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 44
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0093

    .line 45
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->setContentView(I)V

    .line 46
    new-instance p1, Lde/telekom/epub/familysharing/FamilySharingPresenter;

    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p1, p0, p0, v0}, Lde/telekom/epub/familysharing/FamilySharingPresenter;-><init>(Lde/telekom/epub/familysharing/IFamilySharingActivity;Landroid/content/Context;Landroid/content/Intent;)V

    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->presenter:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 269
    invoke-super {p0}, Lde/telekom/epub/ui/activities/BaseActivity;->onDestroy()V

    .line 270
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->bookContainerController:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    if-eqz v0, :cond_0

    .line 271
    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->cleanUp()V

    const/4 v0, 0x0

    .line 272
    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->bookContainerController:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    .line 274
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->presenter:Lde/telekom/epub/familysharing/FamilySharingPresenter;

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->handleOnDestroy()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 0

    return-void
.end method

.method public showContentSelectionGridView(Lde/telekom/epub/business/models/familysharing/MemberData;Lde/telekom/epub/familysharing/FamilySharingPresenter;)V
    .locals 2

    .line 249
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->contentView:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 250
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->contentView:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getPagerSelectionView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 251
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->contentView:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1, v0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->fillShareLabel(Lde/telekom/epub/business/models/familysharing/MemberData;Landroid/widget/LinearLayout;)V

    .line 253
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->bookContainerController:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    if-nez v0, :cond_0

    .line 254
    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    invoke-direct {v0, p0, p2}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;-><init>(Landroid/app/Activity;Lde/telekom/epub/familysharing/FamilySharingPresenter;)V

    iput-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->bookContainerController:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    :cond_0
    if-eqz p1, :cond_1

    .line 257
    iget-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->bookContainerController:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    iget-object p1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->id:Ljava/lang/String;

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->contentView:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1, v0}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->initPagingView(Ljava/lang/String;Landroid/widget/LinearLayout;)V

    goto :goto_0

    .line 259
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->bookContainerController:Lde/telekom/epub/familysharing/FamilySharingBookContainer;

    const/4 p2, 0x0

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->contentView:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2, v0}, Lde/telekom/epub/familysharing/FamilySharingBookContainer;->initPagingView(Ljava/lang/String;Landroid/widget/LinearLayout;)V

    :goto_0
    return-void
.end method

.method public showErrorNotSharedDialog(Ljava/lang/Throwable;)V
    .locals 1

    .line 203
    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingActivity$6;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/familysharing/FamilySharingActivity$6;-><init>(Lde/telekom/epub/familysharing/FamilySharingActivity;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showErrorNotUnSharedDialog(Ljava/lang/Throwable;)V
    .locals 0

    .line 239
    new-instance p1, Lde/telekom/epub/familysharing/FamilySharingActivity$7;

    invoke-direct {p1, p0}, Lde/telekom/epub/familysharing/FamilySharingActivity$7;-><init>(Lde/telekom/epub/familysharing/FamilySharingActivity;)V

    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showMemberSelectionView(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/models/familysharing/MemberData;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p5, :cond_0

    .line 66
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->applicationLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0e0243

    invoke-virtual {p0, v1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 68
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->applicationLabel:Lde/telekom/epub/ui/views/TelekomTextView;

    const v1, 0x7f0e0242

    invoke-virtual {p0, v1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->contentView:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 71
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity;->contentView:Landroid/widget/LinearLayout;

    invoke-direct/range {p0 .. p5}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getMemberSelectionView(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method public showNoContentAvailableDialog(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 10

    if-eqz p1, :cond_0

    .line 280
    iget-object v0, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const v0, 0x7f0e0225

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 281
    iget-object p1, p1, Lde/telekom/epub/business/models/familysharing/MemberData;->name:Ljava/lang/String;

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const p1, 0x7f0e0224

    .line 283
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    move-object v2, p1

    const p1, 0x7f0e0226

    .line 286
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const p1, 0x7f0e0181

    .line 290
    invoke-virtual {p0, p1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lde/telekom/epub/familysharing/FamilySharingActivity$8;

    invoke-direct {v6, p0}, Lde/telekom/epub/familysharing/FamilySharingActivity$8;-><init>(Lde/telekom/epub/familysharing/FamilySharingActivity;)V

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    .line 285
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 300
    invoke-virtual {p0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 301
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    :cond_1
    return-void
.end method

.method public showSharedDialog(Landroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 141
    new-instance v6, Lde/telekom/epub/familysharing/FamilySharingActivity$4;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/familysharing/FamilySharingActivity$4;-><init>(Lde/telekom/epub/familysharing/FamilySharingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v6}, Lde/telekom/epub/familysharing/FamilySharingActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showUnSharedDialog(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 1

    .line 193
    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingActivity$5;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/familysharing/FamilySharingActivity$5;-><init>(Lde/telekom/epub/familysharing/FamilySharingActivity;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    invoke-virtual {p0, v0}, Lde/telekom/epub/familysharing/FamilySharingActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
