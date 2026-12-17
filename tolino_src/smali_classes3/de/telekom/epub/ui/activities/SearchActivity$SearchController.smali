.class Lde/telekom/epub/ui/activities/SearchActivity$SearchController;
.super Ljava/lang/Object;
.source "SearchActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/SearchActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SearchController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 261
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchController;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;Lde/telekom/epub/ui/activities/SearchActivity$1;)V
    .locals 0

    .line 261
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/SearchActivity$SearchController;-><init>(Lde/telekom/epub/ui/activities/SearchActivity;)V

    return-void
.end method


# virtual methods
.method public setShopSearchResults(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 266
    sget-boolean v0, Lde/telekom/epub/application/ApplicationEnviromentProperties;->debugMode:Z

    if-eqz v0, :cond_1

    .line 267
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SearchController - setShopSearchResults"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    invoke-static {}, Lde/telekom/epub/ui/activities/SearchActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "searchController - set Search Result Count: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_0

    const-string v2, "NULL"

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/SearchActivity$SearchController;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/SearchActivity$SearchController$1;

    invoke-direct {v1, p0, p1}, Lde/telekom/epub/ui/activities/SearchActivity$SearchController$1;-><init>(Lde/telekom/epub/ui/activities/SearchActivity$SearchController;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/SearchActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
