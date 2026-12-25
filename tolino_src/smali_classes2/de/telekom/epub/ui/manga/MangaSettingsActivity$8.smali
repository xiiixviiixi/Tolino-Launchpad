.class Lde/telekom/epub/ui/manga/MangaSettingsActivity$8;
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

    .line 245
    iput-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$8;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 248
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$8;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # getter for: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updatingSettings:Z
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$400(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 249
    :cond_9
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$8;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    invoke-static {p1, p2}, Lde/telekom/epub/ui/manga/MangaSettings;->setSleepCover(Landroid/content/Context;Z)V

    .line 250
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$8;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    # invokes: Lde/telekom/epub/ui/manga/MangaSettingsActivity;->updateSettingsUi()V
    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->access$500(Lde/telekom/epub/ui/manga/MangaSettingsActivity;)V

    .line 251
    iget-object p1, p0, Lde/telekom/epub/ui/manga/MangaSettingsActivity$8;->this$0:Lde/telekom/epub/ui/manga/MangaSettingsActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lde/telekom/epub/ui/manga/MangaSleepCover;->onSettingChanged(Landroid/content/Context;)V

    .line 252
    return-void
.end method
