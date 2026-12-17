.class public Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;
.super Ljava/lang/Object;
.source "BrowserActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "storageInterface"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 1591
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public savePasswordDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 20

    move-object/from16 v6, p0

    .line 1638
    iget-object v0, v6, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e0101

    .line 1639
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    const v1, 0x7f0e0102

    .line 1640
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    const v1, 0x7f0e0092

    .line 1641
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v12

    const v1, 0x7f0e0180

    .line 1642
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 1644
    new-instance v14, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$2;

    move-object v0, v14

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$2;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1651
    iget-object v7, v6, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x1

    const/16 v18, 0x1

    const/16 v19, 0x0

    invoke-static/range {v7 .. v19}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 1655
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public saveUsernamePassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1594
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v0, p3}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getDomain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1596
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0, p3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBrowserCredentials(Ljava/lang/String;)Lde/telekom/epub/ui/activities/menu/BrowserCredential;

    move-result-object v0

    .line 1597
    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->username:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->password:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1598
    invoke-virtual {p0, p3, p1, p2, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->savePasswordDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1599
    :cond_0
    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->username:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->password:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1600
    :cond_1
    invoke-virtual {p0, p3, p1, p2, v2}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->updatePasswordDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public saveUsernamePassword(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 1606
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v0, p3}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getDomain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1608
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0, p3}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefBrowserCredentials(Ljava/lang/String;)Lde/telekom/epub/ui/activities/menu/BrowserCredential;

    move-result-object v0

    .line 1609
    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->username:Ljava/lang/String;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->password:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1610
    invoke-virtual {p0, p3, p1, p2, p4}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->savePasswordDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1611
    :cond_0
    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->username:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->password:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->extra:Ljava/lang/String;

    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 1612
    :cond_1
    invoke-virtual {p0, p3, p1, p2, p4}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->updatePasswordDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public updatePasswordDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 20

    move-object/from16 v6, p0

    .line 1617
    iget-object v0, v6, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e0101

    .line 1618
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    const v1, 0x7f0e0103

    .line 1619
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    const v1, 0x7f0e0092

    .line 1620
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v12

    const v1, 0x7f0e0180

    .line 1621
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 1623
    new-instance v14, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;

    move-object v0, v14

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1630
    iget-object v7, v6, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x1

    const/16 v18, 0x1

    const/16 v19, 0x0

    invoke-static/range {v7 .. v19}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 1634
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
