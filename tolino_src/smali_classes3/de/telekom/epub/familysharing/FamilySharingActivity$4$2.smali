.class Lde/telekom/epub/familysharing/FamilySharingActivity$4$2;
.super Ljava/lang/Object;
.source "FamilySharingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingActivity$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/familysharing/FamilySharingActivity$4;

.field final synthetic val$sharedDialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingActivity$4;Landroid/app/Dialog;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4$2;->this$1:Lde/telekom/epub/familysharing/FamilySharingActivity$4;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4$2;->val$sharedDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 160
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4$2;->val$sharedDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 161
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4$2;->this$1:Lde/telekom/epub/familysharing/FamilySharingActivity$4;

    iget-object p1, p1, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->finish()V

    .line 162
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4$2;->this$1:Lde/telekom/epub/familysharing/FamilySharingActivity$4;

    iget-object p1, p1, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharing;->start(Landroid/content/Context;)V

    return-void
.end method
