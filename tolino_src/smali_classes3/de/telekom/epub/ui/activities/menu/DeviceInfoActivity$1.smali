.class Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$1;
.super Ljava/lang/Object;
.source "DeviceInfoActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->initExternalStorageSection()V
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

    .line 339
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 343
    invoke-static {}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->environment_getExternalExtSDStorageState()Ljava/lang/String;

    move-result-object p1

    const-string v0, "mounted"

    .line 344
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 345
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$700(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    goto :goto_0

    .line 347
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$800(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    .line 349
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;->access$900(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity;)V

    return-void
.end method
