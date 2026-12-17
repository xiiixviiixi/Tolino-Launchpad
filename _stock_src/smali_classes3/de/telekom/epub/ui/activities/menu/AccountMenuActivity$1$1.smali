.class Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1;
.super Ljava/lang/Object;
.source "AccountMenuActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 10

    .line 101
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-static {p2}, Lde/telekom/epub/lcp/care/LCPReadiumContentProtection;->deleteAllSavedLcpPassphrases(Landroid/content/Context;)V

    .line 102
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-static {p2}, Lde/telekom/epub/lcp/care/CareExtension;->deleteCareTokenPreferences(Landroid/content/Context;)V

    .line 103
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 105
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;

    iget-object v0, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const p2, 0x7f0e03b7

    .line 106
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const p2, 0x7f0e03b6

    .line 107
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const p2, 0x7f0e01af

    .line 109
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1$1;

    invoke-direct {v6, p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1;)V

    new-instance v9, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1$2;

    invoke-direct {v9, p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1$2;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1$1;)V

    const-string v3, ""

    const-string v4, ""

    const/4 v7, 0x1

    const/4 v8, 0x1

    .line 105
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 121
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method
