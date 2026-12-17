.class final Lde/telekom/epub/reader/ReaderOpeningActivity$4;
.super Ljava/lang/Object;
.source "ReaderOpeningActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderOpeningActivity;->askCustomerRegardingLcpLites(Landroid/content/Context;Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$dialog:Landroid/app/Dialog;

.field final synthetic val$listener:Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;Landroid/app/Dialog;)V
    .locals 0

    .line 245
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$4;->val$listener:Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;

    iput-object p2, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$4;->val$dialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 248
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$4;->val$listener:Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/reader/ReaderOpeningActivity;->access$200(Lde/telekom/epub/reader/ReaderOpeningActivity$OnLitesCheckFinished;Z)V

    .line 249
    iget-object p1, p0, Lde/telekom/epub/reader/ReaderOpeningActivity$4;->val$dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
