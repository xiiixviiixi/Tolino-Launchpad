.class Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$1;
.super Ljava/lang/Object;
.source "FamilySharingSettingsEditFamilyDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 47
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingSettingsEditFamilyDialog;->dismiss()V

    return-void
.end method
