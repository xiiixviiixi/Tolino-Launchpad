.class Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;
.super Ljava/lang/Object;
.source "EpubViewerActivity.java"

# interfaces
.implements Lde/telekom/epub/provider/interfaces/TilesProviderListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/EpubViewerActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TilesListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lde/telekom/epub/provider/interfaces/TilesProviderListener<",
        "Lde/telekom/epub/provider/beans/BitmapIntegerArray;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V
    .locals 0

    .line 1165
    iput-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;Lde/telekom/epub/ui/activities/EpubViewerActivity$1;)V
    .locals 0

    .line 1165
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;-><init>(Lde/telekom/epub/ui/activities/EpubViewerActivity;)V

    return-void
.end method


# virtual methods
.method public addNewlyRequestedTile(Lde/telekom/epub/dom/Tile;)V
    .locals 0

    return-void
.end method

.method public clearRequestedTiles()V
    .locals 0

    return-void
.end method

.method public onTileAvailable(Lde/telekom/epub/dom/Tile;Lde/telekom/epub/provider/beans/BitmapIntegerArray;Z)V
    .locals 2

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    .line 1184
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v0, p2

    const-string p1, "onTileAvailable(%s,%s,%s)"

    invoke-static {p1, v0}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1186
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    if-eqz p1, :cond_0

    new-array p1, v1, [Ljava/lang/Object;

    const-string p2, "onTileAvailable updated dogearvsibility"

    .line 1187
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1188
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/EpubViewerActivity;->dogearControl:Lde/telekom/epub/ui/controller/ControllerDogears;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    iget-object p2, p2, Lde/telekom/epub/ui/activities/EpubViewerActivity;->document:Lde/telekom/epub/dom/interfaces/Document;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/controller/ControllerDogears;->existsDogearOnCurrentPage(Lde/telekom/epub/dom/interfaces/Document;)Z

    move-result p1

    .line 1189
    iget-object p2, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p1, v1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->updateDogearVisibility(Lde/telekom/epub/business/beans/BeanDogear;ZZ)V

    .line 1191
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->prepareTiles()V

    .line 1192
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$200(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/ui/views/EpubView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/EpubView;->postInvalidate()V

    return-void
.end method

.method public bridge synthetic onTileAvailable(Lde/telekom/epub/dom/Tile;Ljava/lang/Object;Z)V
    .locals 0

    .line 1165
    check-cast p2, Lde/telekom/epub/provider/beans/BitmapIntegerArray;

    invoke-virtual {p0, p1, p2, p3}, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;->onTileAvailable(Lde/telekom/epub/dom/Tile;Lde/telekom/epub/provider/beans/BitmapIntegerArray;Z)V

    return-void
.end method

.method public onTileFailed(Lde/telekom/epub/dom/Tile;Ljava/lang/Throwable;)V
    .locals 0

    if-eqz p2, :cond_0

    .line 1199
    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "unknown"

    :goto_0
    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1201
    iget-object p1, p0, Lde/telekom/epub/ui/activities/EpubViewerActivity$TilesListener;->this$0:Lde/telekom/epub/ui/activities/EpubViewerActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/EpubViewerActivity;->access$000(Lde/telekom/epub/ui/activities/EpubViewerActivity;)Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/provider/BufferedBitmapIntegerArrayTilesProvider;->clearCache()V

    return-void
.end method

.method public startTileRequests(Z)V
    .locals 0

    return-void
.end method

.method public stopTileRequests()V
    .locals 0

    return-void
.end method
