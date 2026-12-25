.class Lde/telekom/epub/ui/manga/RakuActivity$13;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/MangaOnline$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/manga/RakuActivity;->onResume()V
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

    .line 272
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$13;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOnlineChanged(Z)V
    .registers 3

    .line 275
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$13;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->applyOnlineState(Z)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$700(Lde/telekom/epub/ui/manga/RakuActivity;Z)V

    .line 276
    return-void
.end method
