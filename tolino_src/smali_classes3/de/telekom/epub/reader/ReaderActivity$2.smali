.class Lde/telekom/epub/reader/ReaderActivity$2;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderActivity;->initContentArea()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderActivity;)V
    .locals 0

    .line 114
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$2;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 117
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$2;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {p1}, Lde/telekom/epub/reader/ReaderActivity;->access$100(Lde/telekom/epub/reader/ReaderActivity;)Lde/telekom/epub/reader/ReaderPresenter;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/reader/ReaderPresenter;->handleToggleDogearButtonPress()V

    return-void
.end method
