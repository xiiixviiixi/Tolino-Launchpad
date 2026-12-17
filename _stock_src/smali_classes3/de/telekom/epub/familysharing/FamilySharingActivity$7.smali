.class Lde/telekom/epub/familysharing/FamilySharingActivity$7;
.super Ljava/lang/Object;
.source "FamilySharingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingActivity;->showErrorNotUnSharedDialog(Ljava/lang/Throwable;)V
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

    .line 239
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$7;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 242
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$7;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    const v1, 0x7f0e026b

    invoke-static {v0, v1}, Lde/telekom/epub/utils/Utils;->showToast(Landroid/content/Context;I)V

    return-void
.end method
