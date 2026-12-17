.class public Lde/telekom/epub/ui/controller/ControllerSelection;
.super Ljava/lang/Object;
.source "ControllerSelection.java"


# static fields
.field public static final SEARCH_SELECTION_COLOR:Ljava/lang/String; = "0x8A8A8A"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    const-class v0, Lde/telekom/epub/ui/controller/ControllerSelection;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lde/telekom/epub/ui/controller/ControllerSelection;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Lde/telekom/epub/dom/rmsdk/RMRenderer;

    invoke-direct {v0}, Lde/telekom/epub/dom/rmsdk/RMRenderer;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/controller/ControllerSelection;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    return-void
.end method


# virtual methods
.method public addSelection(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)I
    .locals 3

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    .line 54
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getInstance()Lde/telekom/epub/application/ApplicationEnviromentProperties;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getLogLevel()I

    move-result p1

    if-nez p1, :cond_3

    .line 56
    sget-object p1, Lde/telekom/epub/ui/controller/ControllerSelection;->TAG:Ljava/lang/String;

    const-string p2, "you cannot add selection with twice the same location,stupid"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 63
    :cond_0
    invoke-interface {p1, p2}, Lde/telekom/epub/dom/interfaces/Location;->compare(Lde/telekom/epub/dom/interfaces/Location;)I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    :cond_1
    move-object v2, p2

    move-object p2, p1

    move-object p1, v2

    .line 69
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerSelection;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object v1, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {v0, v1, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->addHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)I

    move-result p1

    const-string p2, "0x8A8A8A"

    .line 70
    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/controller/ControllerSelection;->changeSelectionColor(ILjava/lang/String;)V

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, -0x1

    :goto_1
    return p1
.end method

.method public changeSelectionColor(ILjava/lang/String;)V
    .locals 2

    .line 86
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerSelection;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object v1, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {v0, v1, p1, p2}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->setHighlightColor(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;ILjava/lang/String;)V

    return-void
.end method

.method public removeSelection(I)V
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 98
    iget-object v0, p0, Lde/telekom/epub/ui/controller/ControllerSelection;->rmRenderer:Lde/telekom/epub/dom/rmsdk/RMRenderer;

    sget-object v1, Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;->HT_ANNOTATION:Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/dom/rmsdk/RMRenderer;->removeHighlight(Lde/telekom/epub/dom/interfaces/Renderer$HighlightType;I)V

    :cond_0
    return-void
.end method
