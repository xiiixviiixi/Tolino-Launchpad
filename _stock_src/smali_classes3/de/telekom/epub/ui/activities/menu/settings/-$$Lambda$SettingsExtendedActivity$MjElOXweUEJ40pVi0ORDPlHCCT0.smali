.class public final synthetic Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$MjElOXweUEJ40pVi0ORDPlHCCT0;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;

.field public final synthetic f$1:Lde/telekom/epub/application/ApplicationPreferencesManager;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;Lde/telekom/epub/application/ApplicationPreferencesManager;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$MjElOXweUEJ40pVi0ORDPlHCCT0;->f$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$MjElOXweUEJ40pVi0ORDPlHCCT0;->f$1:Lde/telekom/epub/application/ApplicationPreferencesManager;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$MjElOXweUEJ40pVi0ORDPlHCCT0;->f$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/-$$Lambda$SettingsExtendedActivity$MjElOXweUEJ40pVi0ORDPlHCCT0;->f$1:Lde/telekom/epub/application/ApplicationPreferencesManager;

    invoke-virtual {v0, v1, p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivity;->lambda$initSleepScreenView$12$SettingsExtendedActivity(Lde/telekom/epub/application/ApplicationPreferencesManager;Landroid/widget/RadioGroup;I)V

    return-void
.end method
