.class Lde/telekom/epub/reader/menu/ReaderMenuView$MenuSearchTouchController;
.super Ljava/lang/Object;
.source "ReaderMenuView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/ReaderMenuView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MenuSearchTouchController"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 906
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuSearchTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V
    .locals 0

    .line 906
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuSearchTouchController;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 910
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f08050b

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 912
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$MenuSearchTouchController;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$1900(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    :goto_0
    return-void
.end method
