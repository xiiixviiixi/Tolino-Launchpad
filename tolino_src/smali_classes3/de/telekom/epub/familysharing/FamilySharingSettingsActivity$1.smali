.class Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$1;
.super Ljava/lang/Object;
.source "FamilySharingSettingsActivity.java"

# interfaces
.implements Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->getEditFamilyListener()Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAddMember()V
    .locals 1

    .line 81
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->access$300(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    return-void
.end method

.method public onEditNickName()V
    .locals 1

    .line 66
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-static {v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)V

    return-void
.end method

.method public onLeaveFamily()V
    .locals 1

    .line 71
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-static {v0, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->access$100(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Landroid/content/Context;)V

    return-void
.end method

.method public onRemoveMember(Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 1

    .line 76
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->access$200(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method
