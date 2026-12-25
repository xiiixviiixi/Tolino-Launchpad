.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$7;
.super Ljava/lang/Object;
.source "MangaSettingsActivity.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/MangaSettingsActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V
    .registers 2

    .line 234
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 237
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updatingSettings:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$400(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 238
    :cond_9
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    .line 239
    nop

    .line 238
    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaSettings;->setAutoDelete(Landroid/content/Context;I)V

    .line 240
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$7;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateSettingsUi()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$500(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 241
    return-void
.end method
