.class Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$3;
.super Ljava/lang/Object;
.source "FamilySharingSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->getMemberListItem(Lde/telekom/epub/business/models/familysharing/MemberData;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;

.field final synthetic val$member:Lde/telekom/epub/business/models/familysharing/MemberData;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    .line 385
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$3;->this$1:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$3;->val$member:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 388
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$3;->this$1:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;

    iget-object p1, p1, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$MemberList$3;->val$member:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-static {p1, v0}, Lde/telekom/epub/familysharing/FamilySharing;->share(Landroid/content/Context;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method
