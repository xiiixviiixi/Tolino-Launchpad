.class Lde/telekom/epub/reader/ReaderOpeningActivity$2;
.super Ljava/lang/Object;
.source "ReaderOpeningActivity.java"

# interfaces
.implements Lde/telekom/epub/lcp/LcpErrorHandler$LcpErrorHandlerView;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderOpeningActivity;->handleOpeningError(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderOpeningActivity;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$2;->this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public killActivity()V
    .locals 1

    .line 170
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$2;->this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-virtual {v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->finish()V

    return-void
.end method

.method public showDialog(Landroid/app/Dialog;)V
    .locals 0

    .line 166
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method
