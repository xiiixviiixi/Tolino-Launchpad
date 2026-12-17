.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$2;
.super Ljava/lang/Object;
.source "SettingsDictionaryActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 122
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    new-instance p2, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    const/4 v1, 0x0

    invoke-direct {p2, v0, v1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;)V

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$502(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/ui/controller/ControllerApplicationSetup;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    .line 123
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, v0, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$600(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 124
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$EmptyViewButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/controller/ControllerApplicationSetup;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/controller/ControllerApplicationSetup;->executeClickAction()V

    :cond_0
    return-void
.end method
