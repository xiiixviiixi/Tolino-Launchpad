.class Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;
.super Ljava/lang/Object;
.source "ContextMenuHandlerDictionary.java"

# interfaces
.implements Lde/telekom/epub/ui/dialog/DictionarySelectionDialog$DictionarySelectionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DictionarySelectionListenerImpl"
.end annotation


# instance fields
.field private showDictionaryWarningMessageInDialog:Z

.field final synthetic this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V
    .locals 0

    .line 750
    iput-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 751
    iput-boolean p2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->showDictionaryWarningMessageInDialog:Z

    return-void
.end method


# virtual methods
.method public onClickedGotoDictionaryMenuButton(Z)V
    .locals 2

    .line 794
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2502(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)Z

    .line 795
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    .line 796
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/RelativeLayout;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 797
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V

    return-void
.end method

.method public onDictionarySelected(Lde/telekom/epub/business/beans/BeanDictionaryInfo;Z)V
    .locals 4

    .line 757
    iget-boolean v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->showDictionaryWarningMessageInDialog:Z

    if-eqz v0, :cond_0

    .line 758
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1600(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)V

    .line 760
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1702(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 761
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1800(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V

    .line 762
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    move-result-object p1

    if-nez p1, :cond_1

    .line 763
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    new-instance v0, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    invoke-direct {v0}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;-><init>()V

    invoke-static {p1, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1902(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;)Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    .line 764
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2000(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setFkeyDeliverable(J)V

    :cond_1
    if-eqz p2, :cond_2

    .line 767
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1700(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setSelectedDictionary(Ljava/lang/String;)V

    .line 770
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1700(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v0

    .line 771
    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isDictionaryLanguageSwapped()Z

    move-result v0

    .line 770
    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setDictionaryLanguageSwapped(Z)V

    goto :goto_0

    .line 773
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1900(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1700(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getFilename()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;->setSelectedWordbook(Ljava/lang/String;)V

    .line 776
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1700(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2100(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Lde/telekom/epub/business/beans/BeanDictionaryInfo;)Ljava/lang/String;

    move-result-object p1

    .line 777
    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$1700(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->getLanguageInCustomOrder(Z)Ljava/lang/String;

    move-result-object v0

    .line 778
    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 779
    iget-object v2, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v0}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->initDictionary(Ljava/io/File;Ljava/lang/String;)V

    .line 780
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {v0}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2200(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lcom/hughes/android/dictionary/TolinoDictionaryInterface;

    move-result-object v0

    invoke-virtual {v0}, Lcom/hughes/android/dictionary/TolinoDictionaryInterface;->getCurrentIndex()Lcom/hughes/android/dictionary/engine/Index;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;->updateIndex(Lcom/hughes/android/dictionary/engine/Index;Z)V

    goto :goto_1

    .line 782
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2300(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)V

    .line 784
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/RelativeLayout;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/RelativeLayout;->isShown()Z

    move-result p1

    if-nez p1, :cond_4

    .line 785
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2400(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Landroid/widget/RelativeLayout;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 787
    :cond_4
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-static {p1, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->access$2502(Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;Z)Z

    .line 788
    iget-object p1, p0, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionarySelectionListenerImpl;->this$0:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    invoke-virtual {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->startSearch()V

    return-void
.end method
