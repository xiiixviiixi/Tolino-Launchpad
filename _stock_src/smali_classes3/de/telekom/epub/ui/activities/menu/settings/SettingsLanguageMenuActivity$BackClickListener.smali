.class Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$BackClickListener;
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
    name = "BackClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$BackClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$1;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$BackClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 55
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$BackClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->finish()V

    return-void
.end method
