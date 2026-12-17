.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$1;
.super Ljava/lang/Object;
.source "SettingsPagingButtonsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->initTitle(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 43
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->onHandleBackArrowClicked()V

    return-void
.end method
