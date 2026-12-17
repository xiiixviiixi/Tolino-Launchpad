.class Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;
.super Ljava/lang/Object;
.source "SettingsExtendedActivityPresenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SettingsView"
.end annotation


# instance fields
.field private height:I

.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

.field private view:Landroid/view/View;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;ILandroid/view/View;)V
    .locals 0

    .line 243
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 244
    iput p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;->height:I

    .line 245
    iput-object p3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;->view:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public getHeight()I
    .locals 1

    .line 249
    iget v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;->height:I

    return v0
.end method

.method public getView()Landroid/view/View;
    .locals 1

    .line 253
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsExtendedActivityPresenter$SettingsView;->view:Landroid/view/View;

    return-object v0
.end method
