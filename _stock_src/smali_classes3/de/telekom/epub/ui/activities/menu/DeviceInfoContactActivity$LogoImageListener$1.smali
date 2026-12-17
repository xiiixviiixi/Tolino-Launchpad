.class Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener$1;
.super Ljava/lang/Object;
.source "DeviceInfoContactActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 39
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->access$000(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;)Lde/telekom/epub/ui/views/TelekomTextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setVisibility(I)V

    .line 40
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$LogoImageListener;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->access$100(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;)Landroid/widget/ImageView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
