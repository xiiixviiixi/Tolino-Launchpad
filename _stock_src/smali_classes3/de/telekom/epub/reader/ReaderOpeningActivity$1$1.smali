.class Lde/telekom/epub/reader/ReaderOpeningActivity$1$1;
.super Ljava/lang/Object;
.source "ReaderOpeningActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderOpeningActivity$1;->onAcquire(Landroid/content/Intent;)V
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

    .line 84
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$1$1;->this$1:Lde/telekom/epub/reader/ReaderOpeningActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 87
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
