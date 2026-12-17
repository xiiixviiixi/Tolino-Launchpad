.class Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager$1;
.super Ljava/lang/Object;
.source "AutomaticPageTurnFunctionality.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->startAutomaticPaging(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;

.field final synthetic val$viewListener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;


# direct methods
.method constructor <init>(Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager$1;->this$0:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;

    iput-object p2, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager$1;->val$viewListener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 168
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager$1;->val$viewListener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    if-eqz v0, :cond_0

    .line 169
    invoke-interface {v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;->onNextView()V

    .line 171
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager$1;->this$0:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;

    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager$1;->val$viewListener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->startAutomaticPaging(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    return-void
.end method
