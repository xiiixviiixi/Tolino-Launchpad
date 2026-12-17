.class Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ChangeLanguageListener;
.super Ljava/lang/Object;
.source "SettingsLanguageMenuActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessBaseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ChangeLanguageListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/business/listener/BusinessBaseListener<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field mSelectedLanguageLocale:Ljava/util/Locale;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;Ljava/util/Locale;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ChangeLanguageListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ChangeLanguageListener;->mSelectedLanguageLocale:Ljava/util/Locale;

    return-void
.end method


# virtual methods
.method public onCallCanceled()V
    .locals 1

    .line 71
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ChangeLanguageListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->hideProgressDialog()V

    return-void
.end method

.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 0

    .line 80
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ChangeLanguageListener;->mSelectedLanguageLocale:Ljava/util/Locale;

    invoke-static {p1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->updateLanguage(Ljava/util/Locale;)V

    return-void
.end method

.method public onCallFinished(Ljava/lang/Boolean;)V
    .locals 0

    .line 87
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ChangeLanguageListener;->mSelectedLanguageLocale:Ljava/util/Locale;

    invoke-static {p1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->updateLanguage(Ljava/util/Locale;)V

    return-void
.end method

.method public bridge synthetic onCallFinished(Ljava/lang/Object;)V
    .locals 0

    .line 59
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$ChangeLanguageListener;->onCallFinished(Ljava/lang/Boolean;)V

    return-void
.end method
