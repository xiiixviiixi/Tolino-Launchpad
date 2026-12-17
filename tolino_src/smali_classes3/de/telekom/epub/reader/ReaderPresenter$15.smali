.class Lde/telekom/epub/reader/ReaderPresenter$15;
.super Ljava/lang/Object;
.source "ReaderPresenter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderPresenter;->getFinishedReadingDialog(Landroid/content/Context;J)Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderPresenter;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderPresenter;)V
    .locals 0

    .line 1022
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$15;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1025
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1026
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderPresenter$15;->this$0:Lde/telekom/epub/reader/ReaderPresenter;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderPresenter;->access$100(Lde/telekom/epub/reader/ReaderPresenter;)Lde/telekom/epub/reader/IContentLayerHandler;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/reader/IContentLayerHandler;->endActivity()V

    return-void
.end method
