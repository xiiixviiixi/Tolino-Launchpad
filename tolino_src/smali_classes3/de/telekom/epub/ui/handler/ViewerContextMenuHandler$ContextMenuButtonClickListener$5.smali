.class Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;
.super Landroid/os/AsyncTask;
.source "ViewerContextMenuHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->initDictionaryHandlerAndExecuteSearch(ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field private documentDictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

.field final synthetic this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

.field final synthetic val$isTranslationLookup:Z

.field final synthetic val$requestListener:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    iput-boolean p2, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->val$isTranslationLookup:Z

    iput-object p3, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->val$requestListener:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x0

    .line 145
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->documentDictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 143
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 4

    .line 150
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 151
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$1100(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p1, v0, v2

    if-eqz p1, :cond_0

    .line 152
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$1100(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lde/telekom/epub/business/DataFacade;->getDictionaryConfiguration(J)Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->documentDictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 143
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 9

    .line 160
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_0

    .line 161
    invoke-static {}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$200()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Restoring last dictionary usage configuration if exists..."

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 163
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    iget-object p1, p1, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    new-instance v8, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$000(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/activities/BasicViewerActivity;

    move-result-object v1

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$1200(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Landroid/view/View;

    move-result-object v2

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    .line 164
    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$1300(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    iget-object v0, v0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$1100(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)J

    move-result-wide v4

    iget-object v6, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->documentDictionaryConfiguration:Lde/telekom/epub/business/beans/BeanDictionaryConfiguration;

    new-instance v7, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5$1;

    invoke-direct {v7, p0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5$1;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;)V

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;-><init>(Landroid/app/Activity;Landroid/view/View;Ljava/lang/String;JLde/telekom/epub/business/beans/BeanDictionaryConfiguration;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryBackButtonListener;)V

    .line 163
    invoke-static {p1, v8}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$802(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;)Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary;

    .line 172
    iget-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->this$1:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;

    iget-boolean v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->val$isTranslationLookup:Z

    iget-object v1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener$5;->val$requestListener:Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;->access$1400(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$ContextMenuButtonClickListener;ZLde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;)V

    return-void
.end method
