.class public Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;
.super Ljava/lang/Object;
.source "OpenLastReadBook.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/functionality/PageButtonHotKeyFunction;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;)Landroid/content/Context;
    .locals 0

    .line 32
    iget-object p0, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;->context:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public getId()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public run()V
    .locals 5

    .line 55
    new-instance v0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;

    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;->context:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;-><init>(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 56
    invoke-virtual {v0, v1}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->setCanceledOnTouchOutside(Z)V

    .line 57
    invoke-virtual {v0}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;->show()V

    .line 60
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    new-instance v2, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$1;

    invoke-direct {v2, p0, v0}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$1;-><init>(Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook$LastReadBookDialog;)V

    const-wide/16 v3, 0xfa0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
