.class Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$6;
.super Ljava/lang/Object;
.source "FamilySharingSettingsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->initViews()V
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

    .line 211
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 214
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->access$700(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    move-result-object p1

    if-nez p1, :cond_0

    .line 215
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    new-instance v0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-static {v1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->access$800(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$EditFamilyListener;)V

    invoke-static {p1, v0}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->access$702(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;)Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    .line 217
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;->access$700(Lde/telekom/epub/familysharing/FamilySharingSettingsActivity;)Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->show()V

    return-void
.end method
