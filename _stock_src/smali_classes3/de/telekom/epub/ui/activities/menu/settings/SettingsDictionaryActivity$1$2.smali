.class Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$2;
.super Ljava/lang/Object;
.source "SettingsDictionaryActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;)V
    .locals 0

    .line 300
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 304
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;)Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;

    move-result-object p1

    .line 305
    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/adapter/DictionaryOverviewAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 306
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1$2;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    const/4 p3, 0x1

    invoke-static {p2, p1, p3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;->access$1900(Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V

    return-void
.end method
