.class Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity$1;
.super Ljava/lang/Object;
.source "SettingsReadingMoreInfoActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;->initContentTitle()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 29
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsReadingMoreInfoActivity;->finishScreen()V

    return-void
.end method
