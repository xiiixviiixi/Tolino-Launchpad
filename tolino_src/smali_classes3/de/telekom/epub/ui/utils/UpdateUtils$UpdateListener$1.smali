.class Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;
.super Ljava/lang/Object;
.source "UpdateUtils.java"

# interfaces
.implements Lde/telekom/epub/business/commands/backend/CommandDictionaryUpdateCheck$DictionaryUpdateCheckListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->checkDictionaryUpdate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public updateCheckIsFinished(Ljava/util/List;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanDictionaryInfo;",
            ">;Z)V"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 177
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 178
    invoke-static {}, Lde/telekom/epub/ui/utils/UpdateUtils;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateDictionariesCheck updateCheckIsFinished dictionaries that could be updated count : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 180
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 178
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 184
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lde/telekom/epub/business/beans/BeanDictionaryInfo;

    .line 185
    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isUpdateAvailable()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lde/telekom/epub/business/beans/BeanDictionaryInfo;->isShouldShowUpdateDialog()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 186
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_3

    .line 189
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_3

    const/4 p1, 0x0

    .line 192
    iget-object p2, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {p2}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$200(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object p2

    new-instance v1, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$1;

    invoke-direct {v1, p0, v0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$1;-><init>(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;Ljava/util/List;)V

    invoke-virtual {p2, v1}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_3
    const/4 p1, 0x1

    :goto_1
    if-eqz p1, :cond_4

    .line 206
    iget-object p1, p0, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;->this$0:Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;

    invoke-static {p1}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;->access$200(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener;)Lde/telekom/epub/ui/activities/BaseActivity;

    move-result-object p1

    new-instance p2, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$2;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1$2;-><init>(Lde/telekom/epub/ui/utils/UpdateUtils$UpdateListener$1;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BaseActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_4
    return-void
.end method
