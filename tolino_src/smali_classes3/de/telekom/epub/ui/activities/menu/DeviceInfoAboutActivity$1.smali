.class Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$1;
.super Ljava/lang/Object;
.source "DeviceInfoAboutActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->initCloudStrings(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 94
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;

    const-class v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "android.intent.action.VIEW"

    .line 95
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "www.mytolino.com/cloud"

    .line 96
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 97
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoAboutActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
