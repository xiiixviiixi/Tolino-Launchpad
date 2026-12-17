.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->getResellerOptionView(Lde/telekom/epub/business/beans/BeanResellerFtu;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;

.field final synthetic val$logoView:Landroid/widget/ImageView;

.field final synthetic val$reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

.field final synthetic val$resellerName:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;Landroid/widget/ImageView;Landroid/widget/TextView;Lde/telekom/epub/business/beans/BeanResellerFtu;)V
    .locals 0

    .line 347
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;->val$logoView:Landroid/widget/ImageView;

    iput-object p3, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;->val$resellerName:Landroid/widget/TextView;

    iput-object p4, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;->val$reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 351
    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1$1;-><init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;)V

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$1;->val$reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    .line 373
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getLogoUrl()Ljava/lang/String;

    move-result-object v1

    .line 351
    invoke-static {v0, v1}, Lde/telekom/epub/business/ContentFacade;->getBitmapAsync(Lde/telekom/epub/business/listener/BusinessBaseListener;Ljava/lang/String;)Lde/telekom/epub/business/CommandCallBean;

    return-void
.end method
