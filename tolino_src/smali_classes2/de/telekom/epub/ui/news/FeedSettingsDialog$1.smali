.class Lde/telekom/epub/ui/news/FeedSettingsDialog$1;
.super Ljava/lang/Object;
.source "FeedSettingsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/FeedSettingsDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/news/FeedSettingsDialog$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V
    .registers 2

    .line 65
    iput-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$1;->this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 68
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$1;->this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;

    # getter for: Lde/telekom/epub/ui/news/FeedSettingsDialog;->dialog:Landroid/app/Dialog;
    invoke-static {p1}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->access$000(Lde/telekom/epub/ui/news/FeedSettingsDialog;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 69
    return-void
.end method
