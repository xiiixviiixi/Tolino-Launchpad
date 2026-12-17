.class Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;
.super Ljava/lang/Object;
.source "DictionarySelectionDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnDictionaryOptionClickListener"
.end annotation


# instance fields
.field private firstLanguageTextView:Lde/telekom/epub/ui/views/TelekomTextView;

.field private final rowPosition:I

.field private secondLanguageTextView:Lde/telekom/epub/ui/views/TelekomTextView;

.field final synthetic this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;I)V
    .locals 0

    .line 84
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    iput p2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->rowPosition:I

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;ILde/telekom/epub/ui/views/TelekomTextView;Lde/telekom/epub/ui/views/TelekomTextView;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    iput p2, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->rowPosition:I

    .line 92
    iput-object p3, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->firstLanguageTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    .line 93
    iput-object p4, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->secondLanguageTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 99
    invoke-static {}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "OnDictionaryOptionClickListener.onClick()"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    iget v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->rowPosition:I

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->access$100(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;)I

    move-result v1

    if-eq v0, v1, :cond_0

    .line 101
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    iget v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->rowPosition:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->setSelectedItem(I)V

    .line 102
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->notifyDataSetChanged()V

    return-void

    .line 105
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0806ba

    if-ne p1, v0, :cond_1

    .line 106
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->firstLanguageTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->secondLanguageTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    if-eqz p1, :cond_1

    .line 107
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    iget v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->rowPosition:I

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->getItem(I)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object p1

    .line 108
    invoke-virtual {p1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->toggleSwap()V

    .line 109
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->firstLanguageTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->access$200(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    move-result-object v1

    const/4 v2, 0x1

    .line 110
    invoke-virtual {p1, v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageInCustomOrder(Z)Ljava/lang/String;

    move-result-object v2

    .line 109
    invoke-virtual {v1, v2}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->secondLanguageTextView:Lde/telekom/epub/ui/views/TelekomTextView;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter$OnDictionaryOptionClickListener;->this$1:Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;->access$200(Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionaryConfigurationAdapter;)Lde/telekom/epub/ui/menu/handler/DictionaryManager;

    move-result-object v1

    const/4 v2, 0x0

    .line 112
    invoke-virtual {p1, v2}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageInCustomOrder(Z)Ljava/lang/String;

    move-result-object p1

    .line 111
    invoke-virtual {v1, p1}, Lde/telekom/epub/ui/menu/handler/DictionaryManager;->getLanguageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomTextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method
