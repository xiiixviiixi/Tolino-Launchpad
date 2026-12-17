.class Lde/telekom/epub/familysharing/FamilySharingActivity$2;
.super Ljava/lang/Object;
.source "FamilySharingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingActivity;->addFamilyMembersToList(Ljava/util/List;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

.field final synthetic val$member:Lde/telekom/epub/business/models/familysharing/MemberData;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingActivity;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$2;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$2;->val$member:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 104
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$2;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->access$100(Lde/telekom/epub/familysharing/FamilySharingActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 105
    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$2;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->access$100(Lde/telekom/epub/familysharing/FamilySharingActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/View;->setEnabled(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 107
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$2;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingActivity;)Lde/telekom/epub/familysharing/FamilySharingPresenter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$2;->val$member:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-virtual {p1, v0}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->handleFamilyMemberSelected(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method
