.class Lde/telekom/epub/ui/news/FeedSettingsDialog$4;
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

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/news/FeedSettingsDialog;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 91
    iput-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$4;->this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;

    iput-object p2, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$4;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 94
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$4;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lde/telekom/epub/ui/news/FeedRepository;->resetCustom(Landroid/content/Context;)V

    .line 95
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$4;->this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;

    # invokes: Lde/telekom/epub/ui/news/FeedSettingsDialog;->clearForm()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->access$200(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V

    .line 96
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$4;->this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;

    # invokes: Lde/telekom/epub/ui/news/FeedSettingsDialog;->refreshList()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->access$300(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V

    .line 97
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$4;->this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;

    # invokes: Lde/telekom/epub/ui/news/FeedSettingsDialog;->notifyChanged()V
    invoke-static {p1}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->access$400(Lde/telekom/epub/ui/news/FeedSettingsDialog;)V

    .line 98
    iget-object p1, p0, Lde/telekom/epub/ui/news/FeedSettingsDialog$4;->this$0:Lde/telekom/epub/ui/news/FeedSettingsDialog;

    const-string v0, "Default Kagi feeds restored"

    # invokes: Lde/telekom/epub/ui/news/FeedSettingsDialog;->toast(Ljava/lang/String;)V
    invoke-static {p1, v0}, Lde/telekom/epub/ui/news/FeedSettingsDialog;->access$500(Lde/telekom/epub/ui/news/FeedSettingsDialog;Ljava/lang/String;)V

    .line 99
    return-void
.end method
