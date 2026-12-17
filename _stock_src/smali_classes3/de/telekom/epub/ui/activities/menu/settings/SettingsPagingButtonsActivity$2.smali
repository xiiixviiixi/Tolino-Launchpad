.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$2;
.super Ljava/lang/Object;
.source "SettingsPagingButtonsActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->initPageButtonInvertView(Z)V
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

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 55
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsActivity;)Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;

    move-result-object p1

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPagingButtonsPresenter;->onHandleInvertPageButtonClicked(Z)V

    return-void
.end method
