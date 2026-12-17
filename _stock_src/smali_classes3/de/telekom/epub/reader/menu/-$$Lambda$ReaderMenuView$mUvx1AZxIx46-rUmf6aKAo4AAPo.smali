.class public final synthetic Lde/telekom/epub/reader/menu/-$$Lambda$ReaderMenuView$mUvx1AZxIx46-rUmf6aKAo4AAPo;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lde/telekom/epub/reader/menu/FontDialog$IDialogFontSelected;


# instance fields
.field public final synthetic f$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method public synthetic constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/reader/menu/-$$Lambda$ReaderMenuView$mUvx1AZxIx46-rUmf6aKAo4AAPo;->f$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    return-void
.end method


# virtual methods
.method public final onFontSelected(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lde/telekom/epub/reader/menu/-$$Lambda$ReaderMenuView$mUvx1AZxIx46-rUmf6aKAo4AAPo;->f$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-virtual {v0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->lambda$showFontDialog$0$ReaderMenuView(Ljava/lang/String;)V

    return-void
.end method
