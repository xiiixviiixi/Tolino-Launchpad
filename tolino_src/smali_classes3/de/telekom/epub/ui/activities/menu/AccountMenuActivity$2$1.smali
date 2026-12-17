.class Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1;
.super Ljava/lang/Object;
.source "AccountMenuActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 10

    .line 197
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p2

    .line 198
    invoke-virtual {p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->removeAllBrowserCredentials()V

    .line 199
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-virtual {p2}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    .line 200
    new-instance v0, Lde/telekom/epub/utils/TolinoCookieManager;

    invoke-direct {v0, p2}, Lde/telekom/epub/utils/TolinoCookieManager;-><init>(Landroid/content/Context;)V

    .line 201
    invoke-virtual {v0}, Lde/telekom/epub/utils/TolinoCookieManager;->removeAllCookies()V

    .line 202
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 204
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;

    iget-object v0, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const p2, 0x7f0e03b1

    .line 205
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const p2, 0x7f0e03b0

    .line 206
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const p2, 0x7f0e01af

    .line 208
    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1$1;

    invoke-direct {v6, p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1;)V

    new-instance v9, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1$2;

    invoke-direct {v9, p0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1$2;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$2$1;)V

    const-string v3, ""

    const-string v4, ""

    const/4 v7, 0x1

    const/4 v8, 0x1

    .line 204
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 220
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method
