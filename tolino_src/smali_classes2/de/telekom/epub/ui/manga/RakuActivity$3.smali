.class Lde/telekom/epub/ui/manga/RakuActivity$3;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/manga/MangaSwipe$Listener;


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

    .line 143
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$3;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSwipe(I)V
    .registers 3

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/manga/RakuActivity$3;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->turn(I)V
    invoke-static {v0, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$200(Lde/telekom/epub/ui/manga/RakuActivity;I)V

    .line 147
    return-void
.end method
