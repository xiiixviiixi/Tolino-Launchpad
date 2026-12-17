.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Lde/telekom/epub/familysharing/FamilySetupStep$Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->initStepReseller()Lde/telekom/epub/familysharing/FamilySetupStep;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

.field final synthetic val$applicationLable:Landroid/widget/TextView;

.field final synthetic val$stepReseller:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;Landroid/widget/TextView;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 305
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->val$applicationLable:Landroid/widget/TextView;

    iput-object p3, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->val$stepReseller:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getResellerOptionView(Lde/telekom/epub/business/beans/BeanResellerFtu;)Landroid/view/View;
    .locals 5

    .line 343
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-virtual {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0b00ab

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0802e6

    .line 344
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 345
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f0802e5

    .line 346
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 347
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;

    invoke-direct {v4, p0, v2, v1, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;Landroid/widget/ImageView;Landroid/widget/TextView;Lde/telekom/epub/business/beans/BeanResellerFtu;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 376
    new-instance v1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$2;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$2;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;Lde/telekom/epub/business/beans/BeanResellerFtu;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method


# virtual methods
.method public cleanUp()V
    .locals 2

    .line 392
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->val$applicationLable:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 393
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$200(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 394
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$400(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public onStepFinish()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public onStepStart()V
    .locals 4

    .line 308
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$400(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 309
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$200(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomButton;->setVisibility(I)V

    .line 310
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->val$applicationLable:Landroid/widget/TextView;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    const v2, 0x7f0e02a4

    invoke-virtual {v1, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 312
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$500(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    const/16 v2, 0xa

    if-ge v0, v2, :cond_1

    const-wide/16 v2, 0x3e8

    .line 315
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    .line 319
    :goto_1
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$500(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_0

    goto :goto_2

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 325
    :cond_1
    :goto_2
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->val$stepReseller:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_5

    .line 327
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$500(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$500(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_4

    .line 332
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$500(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_3

    .line 333
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object v0

    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v2}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$500(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getId()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleSelectedResellerId(J)V

    .line 336
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$500(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanResellerFtu;

    .line 337
    iget-object v2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->val$stepReseller:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->getResellerOptionView(Lde/telekom/epub/business/beans/BeanResellerFtu;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_3

    .line 328
    :cond_4
    :goto_4
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object v0

    new-instance v1, Ljava/lang/Error;

    const-string v2, "Reseller list empty"

    invoke-direct {v1, v2}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleBackendJoinError(Ljava/lang/Throwable;)V

    :cond_5
    return-void
.end method
