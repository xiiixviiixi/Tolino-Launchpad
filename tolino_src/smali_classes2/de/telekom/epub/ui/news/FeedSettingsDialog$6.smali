.class Lde/telekom/epub/ui/news/FeedSettingsDialog$6;
.super Ljava/lang/Object;
.source "FeedSettingsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/news/FeedSettingsDialog;->refreshList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/FeedSettingsDialog;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$6;->this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;

    iput p2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$6;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 159
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$6;->this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;

    iget v0, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$6;->val$index:I

    # invokes: Lde/telekom/epub/ui/news/FeedSettingsDialog;->loadForEdit(I)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->access$600(Lde/telekom/epub/ui/news/FeedSettingsDialog;I)V

    .line 160
    return-void
.end method
