.class Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$SettingsButtonOnClickListener;
.super Ljava/lang/Object;
.source "DeviceInfoAboutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SettingsButtonOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;)V
    .locals 0

    .line 25
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$1;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$SettingsButtonOnClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 29
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->access$000(Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 30
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->finish()V

    goto :goto_0

    .line 31
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->access$100(Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 32
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->access$202(Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;Z)Z

    .line 33
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$SettingsButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/AssetDocumentOpener;->openOpenSourceLicencesDocument(Landroid/content/Context;)V

    :cond_1
    :goto_0
    return-void
.end method
