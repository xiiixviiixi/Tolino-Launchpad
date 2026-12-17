.class public Lde/telekom/epub/ui/activities/UpdateActivity;
.super Lde/telekom/epub/ui/activities/BaseActivity;
.source "UpdateActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;
    }
.end annotation


# static fields
.field private static final ADDITIONAL_LINES_IF_ONLY_THE_FIRST_PAGE:I = 0x2

.field private static final CHARACTERS_PER_LINE:I = 0x37


# instance fields
.field private callBean:Lde/telekom/epub/business/CommandCallBean;

.field private changeLogArray:[Ljava/lang/String;

.field changeLogPages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;",
            ">;"
        }
    .end annotation
.end field

.field private currentChangeLogPage:I

.field private currentPageTemplateString:Ljava/lang/String;

.field private currentPageView:Landroid/widget/TextView;

.field private introMessageTextView1:Landroid/widget/TextView;

.field private introMessageTextView2:Landroid/widget/TextView;

.field private isMandatory:Z

.field private isUpdateDownloadStarted:Z

.field private linesOfResetMessage:I

.field private messageArrayContainer:Landroid/widget/LinearLayout;

.field private nextPageButton:Landroid/view/View;

.field private previousPageButton:Landroid/view/View;

.field private screenTitleTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/BaseActivity;-><init>()V

    const/4 v0, 0x1

    .line 115
    iput v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentChangeLogPage:I

    .line 120
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->isMandatory:Z

    const/4 v0, 0x0

    .line 121
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->isUpdateDownloadStarted:Z

    .line 122
    iput v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->linesOfResetMessage:I

    return-void
.end method

.method static synthetic access$002(Lde/telekom/epub/ui/activities/UpdateActivity;Lde/telekom/epub/business/CommandCallBean;)Lde/telekom/epub/business/CommandCallBean;
    .locals 0

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->callBean:Lde/telekom/epub/business/CommandCallBean;

    return-object p1
.end method

.method static synthetic access$1000(Lde/telekom/epub/ui/activities/UpdateActivity;)Landroid/view/View;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->previousPageButton:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/UpdateActivity;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->gotoPreviousPage()V

    return-void
.end method

.method static synthetic access$1200(Lde/telekom/epub/ui/activities/UpdateActivity;)Z
    .locals 0

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->isFirstPage()Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lde/telekom/epub/ui/activities/UpdateActivity;)I
    .locals 0

    .line 52
    iget p0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentChangeLogPage:I

    return p0
.end method

.method static synthetic access$400(Lde/telekom/epub/ui/activities/UpdateActivity;III)Ljava/lang/String;
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/UpdateActivity;->getChangeLogText(III)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$502(Lde/telekom/epub/ui/activities/UpdateActivity;Z)Z
    .locals 0

    .line 52
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->isUpdateDownloadStarted:Z

    return p1
.end method

.method static synthetic access$600(Lde/telekom/epub/ui/activities/UpdateActivity;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->executeUpdate()V

    return-void
.end method

.method static synthetic access$700(Lde/telekom/epub/ui/activities/UpdateActivity;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->gotoNextPage()V

    return-void
.end method

.method static synthetic access$800(Lde/telekom/epub/ui/activities/UpdateActivity;)Z
    .locals 0

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->isLastPage()Z

    move-result p0

    return p0
.end method

.method static synthetic access$900(Lde/telekom/epub/ui/activities/UpdateActivity;)Landroid/view/View;
    .locals 0

    .line 52
    iget-object p0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->nextPageButton:Landroid/view/View;

    return-object p0
.end method

.method private calculateChangeLogPages()V
    .locals 13

    .line 130
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->isMagnModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x5

    .line 131
    :goto_0
    iget v2, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->linesOfResetMessage:I

    sub-int/2addr v1, v2

    add-int/lit8 v2, v1, 0x2

    if-eqz v0, :cond_1

    const/16 v0, 0x9

    goto :goto_1

    :cond_1
    const/16 v0, 0xd

    .line 137
    :goto_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    .line 138
    new-instance v3, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity;I)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 139
    :goto_2
    iget-object v7, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogArray:[Ljava/lang/String;

    array-length v8, v7

    const/4 v9, 0x1

    if-ge v5, v8, :cond_9

    .line 140
    invoke-direct {p0, v5}, Lde/telekom/epub/ui/activities/UpdateActivity;->getLinesForBulletPoint(I)I

    move-result v7

    add-int/2addr v6, v7

    .line 142
    iget-object v7, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-nez v7, :cond_6

    if-le v6, v1, :cond_8

    if-gt v6, v2, :cond_3

    move v7, v5

    move v10, v6

    const/4 v8, 0x1

    :cond_2
    :goto_3
    add-int/lit8 v11, v7, 0x1

    .line 150
    iget-object v12, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogArray:[Ljava/lang/String;

    array-length v12, v12

    sub-int/2addr v12, v9

    if-ge v7, v12, :cond_4

    if-eqz v8, :cond_4

    .line 151
    invoke-direct {p0, v11}, Lde/telekom/epub/ui/activities/UpdateActivity;->getLinesForBulletPoint(I)I

    move-result v7

    add-int/2addr v10, v7

    move v7, v11

    if-le v10, v2, :cond_2

    const/4 v8, 0x0

    goto :goto_3

    :cond_3
    const/4 v8, 0x0

    :cond_4
    if-nez v8, :cond_8

    .line 161
    invoke-direct {p0, v5}, Lde/telekom/epub/ui/activities/UpdateActivity;->getLinesForBulletPoint(I)I

    move-result v7

    sub-int v8, v6, v1

    sub-int/2addr v7, v8

    if-nez v7, :cond_5

    add-int/lit8 v8, v5, -0x1

    .line 165
    invoke-virtual {v3, v8}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->setEndIndex(I)V

    const/4 v8, 0x0

    goto :goto_4

    :cond_5
    add-int/lit8 v8, v7, 0x1

    .line 168
    invoke-virtual {v3, v5}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->setEndIndex(I)V

    .line 170
    :goto_4
    invoke-virtual {v3, v7}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->setEndAtLine(I)V

    .line 171
    iget-object v7, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    new-instance v3, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;

    invoke-direct {v3, p0, v5, v8}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity;II)V

    goto :goto_5

    .line 177
    :cond_6
    iget-object v7, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v7, v9

    mul-int v7, v7, v0

    add-int/2addr v7, v1

    sub-int v7, v6, v7

    .line 178
    div-int v8, v7, v0

    if-lez v8, :cond_8

    .line 179
    rem-int v8, v7, v0

    if-nez v8, :cond_7

    .line 180
    invoke-virtual {v3, v5}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->setEndIndex(I)V

    .line 181
    iget-object v10, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    new-instance v3, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;

    add-int/lit8 v10, v5, 0x1

    invoke-direct {v3, p0, v10}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity;I)V

    :cond_7
    if-lez v8, :cond_8

    .line 185
    invoke-virtual {v3, v5}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->setEndIndex(I)V

    .line 187
    invoke-direct {p0, v5}, Lde/telekom/epub/ui/activities/UpdateActivity;->getLinesForBulletPoint(I)I

    move-result v8

    sub-int/2addr v7, v0

    sub-int/2addr v8, v7

    .line 190
    invoke-virtual {v3, v8}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->setEndAtLine(I)V

    .line 191
    iget-object v7, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 192
    new-instance v3, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;

    add-int/2addr v8, v9

    invoke-direct {v3, p0, v5, v8}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity;II)V

    :cond_8
    :goto_5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2

    .line 197
    :cond_9
    array-length v0, v7

    sub-int/2addr v0, v9

    invoke-virtual {v3, v0}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->setEndIndex(I)V

    .line 198
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private executeUpdate()V
    .locals 2

    .line 207
    new-instance v0, Lde/telekom/epub/ui/activities/UpdateActivity$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/UpdateActivity$1;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    .line 262
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/UpdateActivity$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method

.method private getChangeLogBulletPoints()[Ljava/lang/String;
    .locals 3

    .line 267
    sget-object v0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->UPDATE_CHANGE_LOG:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getRemoteStringForCurrentLocale(Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 268
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "\r\n"

    .line 270
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "\n"

    .line 275
    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method private getChangeLogText(III)Ljava/lang/String;
    .locals 1

    .line 283
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogArray:[Ljava/lang/String;

    aget-object p1, v0, p1

    if-lez p3, :cond_0

    .line 285
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 287
    :cond_0
    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private getLinesForBulletPoint(I)I
    .locals 3

    .line 294
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogArray:[Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    if-ltz p1, :cond_3

    .line 297
    array-length v2, v0

    if-lt p1, v2, :cond_1

    goto :goto_0

    .line 301
    :cond_1
    aget-object v0, v0, p1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x37

    .line 302
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogArray:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    rem-int/lit8 p1, p1, 0x37

    if-eqz p1, :cond_2

    add-int/lit8 v0, v0, 0x1

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v1
.end method

.method private getResetMessage()Ljava/lang/String;
    .locals 1

    .line 311
    sget-object v0, Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;->UPDATE_RESET_MESSAGE:Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->getRemoteStringForCurrentLocale(Lde/telekom/epub/persistence/db/TableRemoteStrings$RemoteStringKey;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private gotoNextPage()V
    .locals 2

    .line 325
    iget v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentChangeLogPage:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 326
    iget v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentChangeLogPage:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentChangeLogPage:I

    .line 328
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->initChangeLogViews()V

    return-void
.end method

.method private gotoPreviousPage()V
    .locals 2

    .line 333
    iget v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentChangeLogPage:I

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    sub-int/2addr v0, v1

    .line 334
    iput v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentChangeLogPage:I

    .line 336
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->initChangeLogViews()V

    return-void
.end method

.method private initChangeLogViews()V
    .locals 15

    .line 341
    iget v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentChangeLogPage:I

    const/16 v1, 0x8

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v2, :cond_0

    .line 342
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->screenTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 343
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->introMessageTextView1:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 344
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->introMessageTextView2:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 346
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->screenTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 347
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->introMessageTextView1:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 348
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->introMessageTextView2:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 351
    :goto_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogArray:[Ljava/lang/String;

    if-eqz v0, :cond_4

    array-length v0, v0

    if-lez v0, :cond_4

    .line 352
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->messageArrayContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 353
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    iget v1, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentChangeLogPage:I

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;

    .line 354
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->getStartIndex()I

    move-result v1

    .line 355
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->getEndIndex()I

    move-result v10

    move v11, v1

    :goto_1
    if-gt v11, v10, :cond_3

    .line 357
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    const v5, 0x7f0b0029

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v12

    if-ne v11, v1, :cond_1

    .line 360
    invoke-static {v0}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->access$100(Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;)I

    move-result v4

    if-lez v4, :cond_1

    const v4, 0x7f080084

    .line 361
    invoke-virtual {v12, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    const/4 v5, 0x4

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    .line 362
    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->getStartAtCharacterIndex()I

    move-result v4

    move v9, v4

    goto :goto_2

    :cond_1
    const/4 v9, 0x0

    :goto_2
    const v4, 0x7f080085

    .line 365
    invoke-virtual {v12, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Landroid/widget/TextView;

    .line 369
    invoke-direct {p0, v11, v9, v3}, Lde/telekom/epub/ui/activities/UpdateActivity;->getChangeLogText(III)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-ne v10, v11, :cond_2

    .line 370
    invoke-static {v0}, Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;->access$200(Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;)I

    move-result v4

    if-lez v4, :cond_2

    .line 371
    invoke-virtual {v6}, Landroid/widget/TextView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v13

    .line 372
    new-instance v14, Lde/telekom/epub/ui/activities/UpdateActivity$2;

    move-object v4, v14

    move-object v5, p0

    move-object v7, v0

    move v8, v11

    invoke-direct/range {v4 .. v9}, Lde/telekom/epub/ui/activities/UpdateActivity$2;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity;Landroid/widget/TextView;Lde/telekom/epub/ui/activities/UpdateActivity$ChangeLogPage;II)V

    invoke-virtual {v13, v14}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 391
    :cond_2
    iget-object v4, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->messageArrayContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 393
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->messageArrayContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_3

    .line 395
    :cond_4
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->messageArrayContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v0, 0x7f080687

    .line 396
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 398
    :goto_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentPageView:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentPageTemplateString:Ljava/lang/String;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    iget v5, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentChangeLogPage:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v3

    iget-object v3, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v2

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initCommonViews()V
    .locals 8

    .line 403
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateVersionName()Ljava/lang/String;

    move-result-object v0

    .line 404
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->getResetMessage()Ljava/lang/String;

    move-result-object v1

    .line 405
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f080682

    .line 406
    invoke-virtual {p0, v3}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lde/telekom/epub/ui/views/TelekomTextView;

    .line 407
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0e05d2

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "${PRODUCT_NAME}"

    invoke-virtual {v4, v5, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x32

    .line 408
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, "${BATTERY_THRESHOLD_UPDATE}"

    invoke-virtual {v4, v7, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 409
    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 413
    iget-boolean v3, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->isMandatory:Z

    if-eqz v3, :cond_0

    .line 414
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0e05d8

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f0e05d6

    .line 415
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    .line 417
    :cond_0
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0e05d9

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f0e05d7

    .line 418
    invoke-virtual {p0, v4}, Lde/telekom/epub/ui/activities/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_0
    const v6, 0x7f080688

    .line 421
    invoke-virtual {p0, v6}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    iput-object v6, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->screenTitleTextView:Landroid/widget/TextView;

    .line 422
    invoke-virtual {v3, v5, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 423
    iget-object v6, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->screenTitleTextView:Landroid/widget/TextView;

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    .line 426
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    .line 427
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    div-int/lit8 v6, v6, 0x37

    iput v6, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->linesOfResetMessage:I

    .line 428
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    rem-int/lit8 v6, v6, 0x37

    if-eqz v6, :cond_1

    .line 429
    iget v6, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->linesOfResetMessage:I

    add-int/2addr v6, v3

    iput v6, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->linesOfResetMessage:I

    .line 431
    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 434
    :cond_2
    invoke-virtual {v4, v5, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f080683

    .line 435
    invoke-virtual {p0, v2}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->introMessageTextView1:Landroid/widget/TextView;

    .line 436
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0e05d3

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    .line 438
    invoke-virtual {p0, v1, v2}, Lde/telekom/epub/ui/activities/UpdateActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f080684

    .line 439
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->introMessageTextView2:Landroid/widget/TextView;

    .line 440
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f080680

    .line 442
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->messageArrayContainer:Landroid/widget/LinearLayout;

    .line 444
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->getChangeLogBulletPoints()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogArray:[Ljava/lang/String;

    .line 445
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->calculateChangeLogPages()V

    const v0, 0x7f0e05d4

    .line 447
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentPageTemplateString:Ljava/lang/String;

    const v0, 0x7f0800e1

    .line 448
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentPageView:Landroid/widget/TextView;

    .line 450
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->initChangeLogViews()V

    .line 451
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->initControlls()V

    .line 453
    new-instance v0, Lde/telekom/epub/ui/activities/UpdateActivity$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/UpdateActivity$3;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity;)V

    const v1, 0x7f080685

    .line 467
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const v2, 0x7f0e05ce

    .line 468
    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(I)V

    .line 469
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 471
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->isMandatory:Z

    if-eqz v0, :cond_3

    const/16 v0, 0x8

    .line 472
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setVisibility(I)V

    const v1, 0x7f08067f

    .line 473
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    const v0, 0x7f080686

    .line 476
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lde/telekom/epub/ui/views/TelekomButton;

    const v1, 0x7f0e05cf

    .line 477
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setText(I)V

    .line 478
    new-instance v1, Lde/telekom/epub/ui/activities/UpdateActivity$4;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/UpdateActivity$4;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initControlls()V
    .locals 2

    .line 515
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    const v0, 0x7f0800e2

    .line 516
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->nextPageButton:Landroid/view/View;

    const v0, 0x7f0800e3

    .line 517
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->previousPageButton:Landroid/view/View;

    .line 518
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->nextPageButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/activities/UpdateActivity$5;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/UpdateActivity$5;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 529
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->previousPageButton:Landroid/view/View;

    new-instance v1, Lde/telekom/epub/ui/activities/UpdateActivity$6;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/UpdateActivity$6;-><init>(Lde/telekom/epub/ui/activities/UpdateActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 540
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->isLastPage()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 541
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->nextPageButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 543
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->isFirstPage()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 544
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->previousPageButton:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_0

    :cond_1
    const v0, 0x7f0800e0

    .line 548
    invoke-virtual {p0, v0}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method private isFirstPage()Z
    .locals 2

    .line 554
    iget v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentChangeLogPage:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private isLastPage()Z
    .locals 2

    .line 559
    iget v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->currentChangeLogPage:I

    iget-object v1, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->changeLogPages:Ljava/util/List;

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


# virtual methods
.method protected getRootViewId()I
    .locals 1

    const v0, 0x7f08067d

    return v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 568
    invoke-super {p0, p1}, Lde/telekom/epub/ui/activities/BaseActivity;->onCreate(Landroid/os/Bundle;)V

    .line 569
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->showStatusBarNonFullscreen()V

    const p1, 0x7f0b0143

    .line 570
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/UpdateActivity;->setContentView(I)V

    .line 572
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpdateType()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 573
    :goto_0
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->isMandatory:Z

    if-eqz p1, :cond_2

    .line 576
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->disableHomeButton()V

    .line 577
    invoke-static {}, Lde/telekom/epub/application/Globals;->noHomeButtonDevice()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 578
    invoke-static {v0}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->setHomeGestureState(I)V

    .line 581
    :cond_1
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->disableShowMandataryUpdate()V

    .line 582
    invoke-static {}, Lde/telekom/epub/application/receiver/SystemEventReceiver;->lock()V

    .line 585
    :cond_2
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->initCommonViews()V

    .line 586
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->updatePositiveButton()V

    return-void
.end method

.method protected onProgressDialogCancel()V
    .locals 1

    .line 595
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->callBean:Lde/telekom/epub/business/CommandCallBean;

    if-eqz v0, :cond_0

    .line 596
    invoke-static {v0}, Lde/telekom/epub/business/ContentFacade;->killCall(Lde/telekom/epub/business/CommandCallBean;)V

    const/4 v0, 0x0

    .line 597
    iput-object v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->callBean:Lde/telekom/epub/business/CommandCallBean;

    :cond_0
    return-void
.end method

.method protected onWifiRequestCanceled()V
    .locals 0

    return-void
.end method

.method protected onWifiRequestSuccessful()V
    .locals 1

    .line 616
    iget-boolean v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->isUpdateDownloadStarted:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 617
    iput-boolean v0, p0, Lde/telekom/epub/ui/activities/UpdateActivity;->isUpdateDownloadStarted:Z

    .line 618
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UpdateActivity;->executeUpdate()V

    :cond_0
    return-void
.end method

.method public updatePositiveButton()V
    .locals 2

    .line 624
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const v1, 0x7f080686

    .line 625
    invoke-virtual {p0, v1}, Lde/telekom/epub/ui/activities/UpdateActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/ui/views/TelekomButton;

    .line 626
    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsUpdateResume()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f0e05d0

    .line 627
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setText(I)V

    goto :goto_0

    :cond_0
    const v0, 0x7f0e05cf

    .line 629
    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/views/TelekomButton;->setText(I)V

    :goto_0
    return-void
.end method
