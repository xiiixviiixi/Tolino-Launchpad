.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$1;
.super Ljava/lang/Object;
.source "SettingsPinCodeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->initTitle(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 54
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPinCodeActivity;->finish()V

    return-void
.end method
