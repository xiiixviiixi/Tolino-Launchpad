.class Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$1;
.super Ljava/lang/Object;
.source "DeviceInfoContactActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 105
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/DeviceInfoContactActivity;->finish()V

    return-void
.end method
