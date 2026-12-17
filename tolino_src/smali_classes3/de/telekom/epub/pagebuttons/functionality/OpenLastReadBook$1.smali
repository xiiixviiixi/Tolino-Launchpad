.class Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$1;
.super Ljava/lang/Object;
.source "OpenLastReadBook.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;

.field final synthetic val$dialog:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$1;->this$0:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;

    iput-object p2, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$1;->val$dialog:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 63
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$1;->val$dialog:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;

    invoke-virtual {v0}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$1;->val$dialog:Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;

    invoke-virtual {v0}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->dismiss()V

    :cond_0
    return-void
.end method
