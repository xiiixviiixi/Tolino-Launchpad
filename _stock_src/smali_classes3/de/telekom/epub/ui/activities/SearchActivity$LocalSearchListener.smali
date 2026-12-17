.class Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/SearchActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LocalSearchListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 231
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$1;)V
    .locals 0

    .line 231
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    return-void
.end method


# virtual methods
.method public onSearchFinished()V
    .locals 2

    .line 235
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 236
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocalSearchListener - onSearchFinished"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener$1;-><init>(Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setResults(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanSearchResult;",
            ">;)V"
        }
    .end annotation

    .line 256
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$502(Lde/telekom/epub/ui/activities/SearchActivity;Ljava/util/List;)Ljava/util/List;

    return-void
.end method
