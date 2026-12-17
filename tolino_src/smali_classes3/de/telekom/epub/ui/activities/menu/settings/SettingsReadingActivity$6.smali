.class Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$6;
.super Ljava/lang/Object;
.source "SettingsReadingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->initMenuTitle(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$6;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 135
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity$6;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingActivityPresenter;->handleButtonCloseClick()V

    return-void
.end method
