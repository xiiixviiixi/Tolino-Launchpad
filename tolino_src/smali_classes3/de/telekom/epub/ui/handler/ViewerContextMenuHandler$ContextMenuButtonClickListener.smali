.class Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;
.super Ljava/lang/Object;
.source "ViewerContextMenuHandler.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ContextMenuButtonClickListener"
.end annotation


# instance fields
.field private final menuHighlightController:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

.field final synthetic this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->menuHighlightController:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    return-void
.end method

.method static synthetic access$1400(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->executeDictionarySearch(ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V

    return-void
.end method

.method private executeDictionarySearch(ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V
    .locals 3

    .line 125
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$800(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 126
    invoke-static {}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$200()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "executeDictionarySearch Text:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    iget-object v2, v2, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->strSelectedText:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$800(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    iget-object v1, v1, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->strSelectedText:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;->onDictionaryButtonClicked(Ljava/lang/String;ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V

    goto :goto_0

    .line 129
    :cond_0
    invoke-interface {p2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;->onDictionaryRequestFinished()V

    .line 131
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->menuHighlightController:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->deleteHighlight(Z)V

    .line 132
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->hideContextMenu()Z

    return-void
.end method

.method private initDictionaryHandlerAndExecuteSearch(ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V
    .locals 1

    .line 143
    new-instance v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;

    invoke-direct {v0, p0, p1, p2}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Void;

    .line 174
    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 53
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$100(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_0

    .line 59
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->menuHighlightController:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    new-instance v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$1;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->getHighlightedText(Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;)V

    .line 68
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->menuHighlightController:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    invoke-virtual {p1}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->saveCurrentSelection()V

    .line 69
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$300(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->showMenu(ZZ)V

    goto/16 :goto_0

    .line 70
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$400(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 71
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->menuHighlightController:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    new-instance v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$2;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$2;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->getHighlightedText(Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;)V

    .line 79
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$300(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->makeOnlyHighlight()V

    goto/16 :goto_0

    .line 80
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$500(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 82
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$300(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;

    move-result-object p1

    invoke-virtual {p1, v2, v1}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerHighlight;->showMenu(ZZ)V

    goto/16 :goto_0

    .line 83
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$600(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 84
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->menuHighlightController:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    invoke-virtual {p1, v2}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->deleteHighlight(Z)V

    .line 85
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-virtual {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->hideContextMenu()Z

    goto/16 :goto_0

    .line 86
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$700(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    const/16 v3, 0x2710

    const/4 v4, 0x0

    if-ne p1, v0, :cond_5

    .line 87
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->menuHighlightController:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    new-instance v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$3;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$3;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->getHighlightedText(Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;)V

    .line 96
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$000(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/activities/BasicViewerActivity;

    move-result-object p1

    invoke-virtual {p1, v2, v1, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showProgressDialog(ZZI)V

    .line 97
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$800(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    move-result-object p1

    if-nez p1, :cond_4

    .line 98
    new-instance p1, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-direct {p1, v0, v4}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$1;)V

    invoke-direct {p0, v2, p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->initDictionaryHandlerAndExecuteSearch(ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V

    goto :goto_0

    .line 100
    :cond_4
    new-instance p1, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-direct {p1, v0, v4}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$1;)V

    invoke-direct {p0, v2, p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->executeDictionarySearch(ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V

    goto :goto_0

    .line 103
    :cond_5
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$1000(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/views/MenuSliderButton;

    move-result-object v0

    if-ne p1, v0, :cond_7

    .line 104
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->menuHighlightController:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    new-instance v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$4;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$4;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->getHighlightedText(Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight$GetSelectedTextAsyncListener;)V

    .line 113
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$000(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/activities/BasicViewerActivity;

    move-result-object p1

    invoke-virtual {p1, v2, v1, v3}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->showProgressDialog(ZZI)V

    .line 114
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$800(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    move-result-object p1

    if-nez p1, :cond_6

    .line 115
    new-instance p1, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-direct {p1, v0, v4}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$1;)V

    invoke-direct {p0, v1, p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->initDictionaryHandlerAndExecuteSearch(ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V

    goto :goto_0

    .line 117
    :cond_6
    new-instance p1, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-direct {p1, v0, v4}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$1;)V

    invoke-direct {p0, v1, p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->executeDictionarySearch(ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V

    .line 120
    :cond_7
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->menuHighlightController:Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;

    invoke-virtual {p1}, Lde/telekom/epub/ui/menu/controller/ContextMenuControllerHighlight;->finishSelection()V

    return-void
.end method
