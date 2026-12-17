.class Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$MenuBackButtonListener;
.super Ljava/lang/Object;
.source "SkotiDeviceManagementActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MenuBackButtonListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$MenuBackButtonListener;->this$0:Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$1;)V
    .locals 0

    .line 230
    invoke-direct {p0, p1}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$MenuBackButtonListener;-><init>(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 234
    iget-object p1, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$MenuBackButtonListener;->this$0:Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;

    invoke-static {p1}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->access$100(Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 235
    iget-object p1, p0, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity$MenuBackButtonListener;->this$0:Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;

    invoke-virtual {p1}, Lde/telekom/epub/skoti/SkotiDeviceManagementActivity;->finish()V

    return-void
.end method
