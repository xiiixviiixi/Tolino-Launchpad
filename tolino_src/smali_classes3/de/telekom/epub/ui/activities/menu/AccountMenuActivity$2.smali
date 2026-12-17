.class Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;
.super Ljava/lang/Object;
.source "AccountMenuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 13

    .line 190
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const p1, 0x1040014

    .line 191
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const v2, 0x7f0e03af

    .line 192
    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const v3, 0x7f0e01af

    .line 193
    invoke-virtual {p1, v3}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const v3, 0x7f0e0180

    invoke-virtual {p1, v3}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;)V

    new-instance v8, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$2;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$2;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;)V

    const-string v3, ""

    const-string v4, ""

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    .line 190
    invoke-static/range {v0 .. v12}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 227
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method
