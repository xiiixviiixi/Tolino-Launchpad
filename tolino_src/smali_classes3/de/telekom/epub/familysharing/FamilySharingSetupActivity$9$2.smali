.class Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9$2;
.super Ljava/lang/Object;
.source "FamilySharingSetupActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->cleanUp()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9$2;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 258
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9$2;->this$1:Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;

    iget-object p1, p1, Lde/telekom/epub/familysharing/FamilySharingSetupActivity$9;->this$0:Lde/telekom/epub/familysharing/FamilySharingSetupActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingSetupActivity;)Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingSetupPresenter;->handlePreviousStep()V

    return-void
.end method
