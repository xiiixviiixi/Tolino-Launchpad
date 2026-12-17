.class Lde/telekom/epub/familysharing/FamilySharingActivity$8;
.super Ljava/lang/Object;
.source "FamilySharingActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingActivity;->showNoContentAvailableDialog(Lde/telekom/epub/business/models/familysharing/MemberData;)V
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

    .line 291
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$8;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 294
    iget-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$8;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-virtual {p1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->finish()V

    return-void
.end method
