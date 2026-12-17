.class Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;
.super Ljava/lang/Object;
.source "DictionaryUpdatesAvailableDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OkButtonCLickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$1;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;-><init>(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 51
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->dismiss()V

    .line 52
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$100(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)V

    .line 53
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$300(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0xb

    const/4 v1, 0x1

    if-le p1, v1, :cond_0

    .line 55
    new-instance p1, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$400(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Landroid/app/Activity;

    move-result-object v1

    const-class v2, Lde/telekom/epub/ui/activities/menu/settings/SettingsDictionaryActivity;

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 56
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$500(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Z

    move-result v1

    const-string v2, "de.telekom.epub.intent.EXTRA_SHOW_WORDBOOK_DICTIONARIES"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 57
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$400(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 59
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$300(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Ljava/util/List;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 60
    new-instance p1, Landroid/content/Intent;

    iget-object v2, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-static {v2}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$400(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Landroid/app/Activity;

    move-result-object v2

    const-class v3, Lde/telekom/epub/ui/activities/DownloadDictionaryActivity;

    invoke-direct {p1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 61
    iget-object v2, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    .line 62
    invoke-static {v2}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$300(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/Serializable;

    const-string v2, "de.telekom.epub.intent.EXTRA_DICTIONARY_THAT_SHOULD_BE_DOWNLOADED"

    .line 61
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 63
    iget-object v1, p0, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog$OkButtonCLickListener;->this$0:Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;

    invoke-static {v1}, Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;->access$400(Lde/telekom/epub/ui/dialog/DictionaryUpdatesAvailableDialog;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    :cond_1
    :goto_0
    return-void
.end method
