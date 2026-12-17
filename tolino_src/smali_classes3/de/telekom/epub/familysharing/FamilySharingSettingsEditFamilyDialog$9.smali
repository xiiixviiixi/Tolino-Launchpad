.class Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$9;
.super Ljava/lang/Object;
.source "FamilySharingSettingsEditFamilyDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->showConfirmDeleteMemberDialog(Lde/telekom/epub/business/models/familysharing/MemberData;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

.field final synthetic val$confirmDeleteMemberDialog:Landroid/app/Dialog;

.field final synthetic val$member:Lde/telekom/epub/business/models/familysharing/MemberData;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;Lde/telekom/epub/business/models/familysharing/MemberData;Landroid/app/Dialog;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$9;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$9;->val$member:Lde/telekom/epub/business/models/familysharing/MemberData;

    iput-object p3, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$9;->val$confirmDeleteMemberDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 154
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$9;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->access$000(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;)Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$9;->val$member:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-interface {p1, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;->onRemoveMember(Lde/telekom/epub/business/models/familysharing/MemberData;)V

    .line 155
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$9;->val$confirmDeleteMemberDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
