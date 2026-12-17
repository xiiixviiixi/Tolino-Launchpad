.class Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$LanguageItemClickListener;
.super Ljava/lang/Object;
.source "SettingsLanguageMenuActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LanguageItemClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$LanguageItemClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$1;)V
    .locals 0

    .line 100
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$LanguageItemClickListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)V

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

    .line 104
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$LanguageItemClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Locale;

    .line 105
    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$LanguageItemClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-static {p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)Lde/telekom/epub/ui/adapter/LanguageListAdapter;

    move-result-object p2

    invoke-virtual {p2, p1}, Lde/telekom/epub/ui/adapter/LanguageListAdapter;->setSelectedLanguage(Ljava/util/Locale;)V

    .line 106
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$LanguageItemClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)Lde/telekom/epub/ui/views/PagingView;

    move-result-object p2

    invoke-static {p1, p2}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->access$300(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;Lde/telekom/epub/ui/views/PagingView;)V

    .line 107
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity$LanguageItemClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsLanguageMenuActivity;)V

    return-void
.end method
