.class Lde/telekom/epub/reader/ReaderOpeningActivity$3$1;
.super Ljava/lang/Object;
.source "ReaderOpeningActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderOpeningActivity$3;->onNotifyCustomer(Landroid/app/Dialog;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderOpeningActivity$3;

.field final synthetic val$dialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderOpeningActivity$3;Landroid/app/Dialog;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$3$1;->this$0:Lde/telekom/epub/reader/ReaderOpeningActivity$3;

    iput-object p2, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$3$1;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 216
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$3$1;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
