.class Lde/telekom/epub/ui/manga/RakuDetailActivity$15;
.super Ljava/lang/Object;
.source "RakuDetailActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortChapters()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lorg/json/JSONObject;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuDetailActivity;)V
    .registers 2

    .line 635
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 635
    check-cast p1, Lorg/json/JSONObject;

    check-cast p2, Lorg/json/JSONObject;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/manga/RakuDetailActivity$15;->compare(Lorg/json/JSONObject;Lorg/json/JSONObject;)I

    move-result p1

    return p1
.end method

.method public compare(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .registers 12

    .line 638
    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterNumber(Lorg/json/JSONObject;)D
    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3200(Lorg/json/JSONObject;)D

    move-result-wide v0

    .line 639
    # invokes: Lde/telekom/epub/ui/manga/RakuDetailActivity;->chapterNumber(Lorg/json/JSONObject;)D
    invoke-static {p2}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$3200(Lorg/json/JSONObject;)D

    move-result-wide v2

    .line 640
    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v4

    .line 641
    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v5

    .line 643
    const/4 v6, 0x1

    const/4 v7, -0x1

    const/4 v8, 0x0

    if-nez v4, :cond_25

    if-nez v5, :cond_25

    .line 644
    cmpg-double v4, v0, v2

    if-gez v4, :cond_1d

    const/4 v6, -0x1

    goto :goto_23

    :cond_1d
    cmpl-double v4, v0, v2

    if-lez v4, :cond_22

    goto :goto_23

    :cond_22
    const/4 v6, 0x0

    :goto_23
    move v8, v6

    goto :goto_2e

    .line 645
    :cond_25
    if-eq v4, v5, :cond_2d

    .line 646
    if-eqz v4, :cond_2a

    goto :goto_2b

    :cond_2a
    const/4 v6, -0x1

    :goto_2b
    move v8, v6

    goto :goto_2e

    .line 648
    :cond_2d
    nop

    .line 650
    :goto_2e
    if-nez v8, :cond_52

    .line 651
    nop

    .line 652
    const-string v0, "title"

    const-string v1, ""

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 653
    invoke-static {p2, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 651
    invoke-static {v2, v0}, Lde/telekom/epub/ui/manga/MangaStore;->naturalCompare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 654
    if-nez v8, :cond_52

    .line 655
    nop

    .line 656
    const-string v0, "id"

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 657
    invoke-static {p2, v0, v1}, Lde/telekom/epub/ui/manga/RakuClient;->str(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 655
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaStore;->naturalCompare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 660
    :cond_52
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuDetailActivity$15;->this$0:Lde/telekom/epub/ui/manga/RakuDetailActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuDetailActivity;->sortDescending:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/RakuDetailActivity;->access$400(Lde/telekom/epub/ui/manga/RakuDetailActivity;)Z

    move-result p1

    if-eqz p1, :cond_5b

    neg-int v8, v8

    :cond_5b
    return v8
.end method
