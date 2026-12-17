.class public final synthetic Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$SS3hGA9HXRLiK_U_eCf2k-WqaD8;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Lde/telekom/epub/ui/views/TelekomSwitchButton;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;Landroid/widget/TextView;Lde/telekom/epub/ui/views/TelekomSwitchButton;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$SS3hGA9HXRLiK_U_eCf2k-WqaD8;->f$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$SS3hGA9HXRLiK_U_eCf2k-WqaD8;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$SS3hGA9HXRLiK_U_eCf2k-WqaD8;->f$2:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$SS3hGA9HXRLiK_U_eCf2k-WqaD8;->f$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$SS3hGA9HXRLiK_U_eCf2k-WqaD8;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$SS3hGA9HXRLiK_U_eCf2k-WqaD8;->f$2:Lde/telekom/epub/ui/views/TelekomSwitchButton;

    invoke-virtual {v0, v1, v2, p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->lambda$initAutoShutDownView$13$SettingsExtendedActivity(Landroid/widget/TextView;Lde/telekom/epub/ui/views/TelekomSwitchButton;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
