.class Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$1;
.super Ljava/lang/Object;
.source "SettingsLanguageMenuActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->applyOtherLanguageSpecificSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

.field final synthetic val$newTitle:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;Ljava/lang/String;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$1;->val$newTitle:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 126
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$1;->val$newTitle:Ljava/lang/String;

    invoke-static {v0}, Lde/telekom/epub/business/DataFacade;->updateTitleOfNotesDeliverable(Ljava/lang/String;)V

    return-void
.end method
