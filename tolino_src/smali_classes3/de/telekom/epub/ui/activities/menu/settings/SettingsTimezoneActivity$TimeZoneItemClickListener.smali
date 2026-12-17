.class Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$TimeZoneItemClickListener;
.super Ljava/lang/Object;
.source "SettingsTimezoneActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TimeZoneItemClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$TimeZoneItemClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$1;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$TimeZoneItemClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;)V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 53
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$TimeZoneItemClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;)Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    .line 55
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$TimeZoneItemClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;

    const-string p3, "id"

    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p2, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mSelectedTimeZone:Ljava/lang/String;

    .line 56
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$TimeZoneItemClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;)Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;

    move-result-object p1

    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity$TimeZoneItemClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/menu/settings/SettingsTimezoneActivity;->mSelectedTimeZone:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/adapter/TimeZoneListAdapter;->setSelectedTimeZoneByTimeZoneId(Ljava/lang/String;)V

    return-void
.end method
