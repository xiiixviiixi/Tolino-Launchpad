.class Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$6;
.super Ljava/lang/Object;
.source "FamilySharingSettingsEditFamilyDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->updateMemberListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

.field final synthetic val$member:Lde/telekom/epub/business/models/familysharing/MemberData;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;Lde/telekom/epub/business/models/familysharing/MemberData;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$6;->val$member:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 111
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$6;->val$member:Lde/telekom/epub/business/models/familysharing/MemberData;

    invoke-static {p1, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->access$100(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;Lde/telekom/epub/business/models/familysharing/MemberData;)V

    return-void
.end method
