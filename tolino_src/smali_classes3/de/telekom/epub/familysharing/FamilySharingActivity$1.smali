.class Lde/telekom/epub/familysharing/FamilySharingActivity$1;
.super Ljava/lang/Object;
.source "FamilySharingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingActivity;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 55
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$1;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-static {p1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->access$000(Lde/telekom/epub/familysharing/FamilySharingActivity;)Lde/telekom/epub/familysharing/FamilySharingPresenter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingPresenter;->handleBackButtonPressed()V

    return-void
.end method
