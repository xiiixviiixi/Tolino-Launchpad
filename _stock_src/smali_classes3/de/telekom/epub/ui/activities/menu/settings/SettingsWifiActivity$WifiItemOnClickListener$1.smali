.class Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener$1;
.super Ljava/lang/Object;
.source "SettingsWifiActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;I)V
    .locals 0

    .line 338
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;

    iput p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 341
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    .line 342
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;

    iget p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener$1;->val$position:I

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsWifiActivity$WifiItemOnClickListener;->resumeOnItemClick(I)V

    return-void
.end method
