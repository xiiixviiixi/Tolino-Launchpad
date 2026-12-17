.class Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ApplyButtonListener;
.super Ljava/lang/Object;
.source "SettingsLanguageMenuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ApplyButtonListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ApplyButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$1;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ApplyButtonListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 45
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ApplyButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)Landroid/widget/Button;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 46
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ApplyButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->getSelectedItem()Ljava/util/Locale;

    move-result-object p1

    new-instance v1, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ChangeLanguageListener;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ApplyButtonListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    .line 47
    invoke-static {v2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->getSelectedItem()Ljava/util/Locale;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ChangeLanguageListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;Ljava/util/Locale;)V

    .line 46
    invoke-static {v0, p1, v1}, Lde/telekom/epub/business/ContentFacade;->initLanguageContent(ZLjava/util/Locale;Lde/telekom/epub/business/listener/BusinessBaseListener;)Lde/telekom/epub/business/CommandCallBean;

    return-void
.end method
