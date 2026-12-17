.class Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/SearchActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LocalSearchBusinessListener"
.end annotation


# instance fields
.field private final searchResultListener:Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;)V
    .locals 1

    .line 194
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 195
    sget-boolean p1, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz p1, :cond_0

    .line 196
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "LocalSearchBusinessListener - LocalSearchBusinessListener"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    :cond_0
    iput-object p2, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;->searchResultListener:Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;

    return-void
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 204
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "LocalSearchBusinessListener - onCallFailed"

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DB Access for search failed."

    invoke-static {p1, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    new-instance v0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener$1;

    invoke-direct {v0, p0}, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener$1;-><init>(Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;)V

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 223
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_0

    .line 224
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocalSearchBusinessListener - onCallFinished"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Database access for search successfull."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$LocalSearchBusinessListener;->searchResultListener:Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;

    invoke-interface {v0}, Lde/telekom/epub/ui/activities/SearchActivity$SearchResultListener;->onSearchFinished()V

    return-void
.end method
