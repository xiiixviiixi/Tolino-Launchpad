.class Lde/telekom/epub/reader/ReaderOpeningActivity$1$2;
.super Ljava/lang/Object;
.source "ReaderOpeningActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderOpeningActivity$1;->onNotifyCustomer(Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/ReaderOpeningActivity$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderOpeningActivity$1;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1$2;->this$1:Lde/telekom/epub/reader/ReaderOpeningActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 118
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1$2;->this$1:Lde/telekom/epub/reader/ReaderOpeningActivity$1;

    iget-object v0, v0, Lde/telekom/epub/reader/ReaderOpeningActivity$1;->this$0:Lde/telekom/epub/reader/ReaderOpeningActivity;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->access$100(Lde/telekom/epub/reader/ReaderOpeningActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
