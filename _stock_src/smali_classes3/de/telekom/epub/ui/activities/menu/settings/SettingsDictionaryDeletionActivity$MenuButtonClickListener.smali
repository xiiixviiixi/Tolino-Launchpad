.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;
.super Ljava/lang/Object;
.source "SettingsDictionaryDeletionActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MenuButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$1;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 14

    .line 74
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 75
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_2

    .line 76
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0e04fd

    .line 77
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 78
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object p1

    .line 79
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0e04fb

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "${PRODUCT_NAME}"

    .line 80
    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 82
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0e04fc

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 84
    new-instance v8, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener$1;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;)V

    .line 93
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x1

    const/4 v13, 0x0

    invoke-static/range {v1 .. v13}, Lde/telekom/epub/ui/dialog/DialogFactory;->createTwoButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Landroid/content/DialogInterface$OnClickListener;ZZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object p1

    .line 96
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    goto :goto_1

    .line 98
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$700(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 99
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 100
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->setResult(I)V

    goto :goto_0

    .line 102
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->setResult(I)V

    .line 104
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity$MenuButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryDeletionActivity;->finish()V

    :cond_2
    :goto_1
    return-void
.end method
