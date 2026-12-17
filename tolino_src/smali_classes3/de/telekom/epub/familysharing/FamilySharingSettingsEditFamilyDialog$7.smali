.class Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$7;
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


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;Landroid/app/Dialog;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$7;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$7;->val$confirmDeleteMemberDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 130
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$7;->val$confirmDeleteMemberDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
