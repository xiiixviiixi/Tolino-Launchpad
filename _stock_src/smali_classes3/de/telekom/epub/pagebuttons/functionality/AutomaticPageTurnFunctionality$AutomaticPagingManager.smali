.class public Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;
.super Ljava/lang/Object;
.source "AutomaticPageTurnFunctionality.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AutomaticPagingManager"
.end annotation


# static fields
.field private static instance:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;


# instance fields
.field private autoPagingOn:Z

.field private handler:Landroid/os/Handler;

.field private runnable:Ljava/lang/Runnable;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 116
    iput-boolean v0, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->autoPagingOn:Z

    return-void
.end method

.method public static getInstance()Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;
    .locals 1

    .line 126
    sget-object v0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->instance:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;

    if-nez v0, :cond_0

    .line 127
    new-instance v0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;

    invoke-direct {v0}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;-><init>()V

    sput-object v0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->instance:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;

    .line 129
    :cond_0
    sget-object v0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->instance:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;

    return-object v0
.end method


# virtual methods
.method public getAutoPagingEnabled()Z
    .locals 1

    .line 138
    iget-boolean v0, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->autoPagingOn:Z

    return v0
.end method

.method public setAutoPagingActive(ZLde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V
    .locals 0

    .line 147
    iput-boolean p1, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->autoPagingOn:Z

    if-eqz p1, :cond_0

    .line 149
    invoke-virtual {p0, p2}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->startAutomaticPaging(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    goto :goto_0

    .line 151
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->runnable:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method public startAutomaticPaging(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V
    .locals 3

    .line 164
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->handler:Landroid/os/Handler;

    .line 165
    new-instance v0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager$1;

    invoke-direct {v0, p0, p1}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager$1;-><init>(Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    iput-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->runnable:Ljava/lang/Runnable;

    .line 174
    iget-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->handler:Landroid/os/Handler;

    invoke-static {}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;->access$000()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
