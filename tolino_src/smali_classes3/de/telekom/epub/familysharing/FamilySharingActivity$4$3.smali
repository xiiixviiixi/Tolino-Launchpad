.class Lde/telekom/epub/familysharing/FamilySharingActivity$4$3;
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

    .line 166
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4$3;->this$1:Lde/telekom/epub/familysharing/FamilySharingActivity$4;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4$3;->val$sharedDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 169
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4$3;->val$sharedDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 170
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$4$3;->this$1:Lde/telekom/epub/familysharing/FamilySharingActivity$4;

    iget-object p1, p1, Lde/telekom/epub/familysharing/FamilySharingActivity$4;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingActivity;)Lde/telekom/epub/familysharing/FamilySharingPresenter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->handleShareAnotherBook()V

    return-void
.end method
