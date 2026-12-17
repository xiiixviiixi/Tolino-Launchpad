.class Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5$1;
.super Ljava/lang/Object;
.source "DeviceInfoActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5;)V
    .locals 0

    .line 547
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5$1;->this$1:Lde/telekom/epub/ui/activities/menu/DeviceInfoActivity$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 550
    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    return-void
.end method
