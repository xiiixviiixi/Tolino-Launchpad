.class Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$2;
.super Ljava/lang/Object;
.source "DeviceInfoActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->initHardwareSoftwareSection()V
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

    .line 429
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 433
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$1008(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)I

    move-result p1

    const/4 v0, 0x6

    if-lt p1, v0, :cond_2

    .line 434
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$1002(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;I)I

    .line 436
    invoke-static {}, Lde/telekom/epub/application/Globals;->isOreoOrLater()Z

    move-result p1

    const-string v1, "unknown"

    if-eqz p1, :cond_0

    const-string p1, "ro.hw.pcb_name"

    .line 437
    invoke-static {p1, v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->systemProperties_get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "ro.product.hardwareSubType"

    .line 439
    invoke-static {p1, v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->systemProperties_get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 440
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string p1, "ro.product.hardwareType"

    .line 441
    invoke-static {p1, v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->systemProperties_get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 444
    :cond_1
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    const-string v2, "Hardware Type"

    invoke-static {v1, v2, p1, v0, v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;Ljava/lang/String;Ljava/lang/String;ZZ)V

    :cond_2
    return-void
.end method
