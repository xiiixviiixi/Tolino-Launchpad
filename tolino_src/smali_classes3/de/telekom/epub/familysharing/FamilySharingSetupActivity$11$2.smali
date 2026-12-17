.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$2;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;Lde/telekom/epub/business/beans/BeanResellerFtu;)V
    .locals 0

    .line 376
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$2;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$2;->val$reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 379
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$2;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;

    iget-object p1, p1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$11$2;->val$reseller:Lde/telekom/epub/business/beans/BeanResellerFtu;

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanResellerFtu;->getId()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handleSelectedResellerId(J)V

    return-void
.end method
