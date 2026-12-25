.class Lde/telekom/epub/ui/manga/RakuActivity$6;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/manga/RakuActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/manga/RakuActivity;)V
    .registers 2

    .line 188
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$6;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 191
    iget-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$6;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/manga/MangaSettingsActivity;->show(Landroid/app/Activity;Z)V

    .line 192
    return-void
.end method
