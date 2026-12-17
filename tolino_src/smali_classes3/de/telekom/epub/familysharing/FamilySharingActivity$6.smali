.class Lde/telekom/epub/familysharing/FamilySharingActivity$6;
.super Ljava/lang/Object;
.source "FamilySharingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/familysharing/FamilySharingActivity;->showErrorNotSharedDialog(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/familysharing/FamilySharingActivity;Ljava/lang/Throwable;)V
    .locals 0

    .line 203
    iput-object p1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    iput-object p2, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$6;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 206
    iget-object v0, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$6;->this$0:Lde/telekom/epub/familysharing/FamilySharingActivity;

    iget-object v1, p0, Lde/telekom/epub/familysharing/FamilySharingActivity$6;->val$fail:Ljava/lang/Throwable;

    invoke-static {v0, v1}, Lde/telekom/epub/familysharing/FamilySharingActivity;->access$200(Lde/telekom/epub/familysharing/FamilySharingActivity;Ljava/lang/Throwable;)I

    move-result v1

    invoke-static {v0, v1}, Lde/telekom/epub/utils/Utils;->showToast(Landroid/content/Context;I)V

    return-void
.end method
