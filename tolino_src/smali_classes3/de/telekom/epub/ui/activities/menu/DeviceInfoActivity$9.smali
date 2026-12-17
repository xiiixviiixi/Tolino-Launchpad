.class Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$9;
.super Lde/telekom/epub/utils/reflection/ProxyStorageEventListener;
.source "DeviceInfoActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->registerExternalStorageListener()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V
    .locals 0

    .line 783
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$9;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-direct {p0}, Lde/telekom/epub/utils/reflection/ProxyStorageEventListener;-><init>()V

    return-void
.end method


# virtual methods
.method protected onStorageStateChanged(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 786
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$9;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$900(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    return-void
.end method
