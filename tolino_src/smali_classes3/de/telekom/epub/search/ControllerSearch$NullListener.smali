.class Lde/telekom/epub/search/ControllerSearch$NullListener;
.super Ljava/lang/Object;
.source "ControllerSearch.java"

# interfaces
.implements Lde/telekom/epub/search/ControllerSearch$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/search/ControllerSearch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NullListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/search/ControllerSearch;


# direct methods
.method private constructor <init>(Lde/telekom/epub/search/ControllerSearch;)V
    .locals 0

    .line 290
    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearch$NullListener;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/search/ControllerSearch;Lde/telekom/epub/search/ControllerSearch$1;)V
    .locals 0

    .line 290
    invoke-direct {p0, p1}, Lde/telekom/epub/search/ControllerSearch$NullListener;-><init>(Lde/telekom/epub/search/ControllerSearch;)V

    return-void
.end method


# virtual methods
.method public onSearchCanceled(Z)V
    .locals 0

    return-void
.end method

.method public onSearchStart(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
