.class Lde/telekom/epub/ui/manga/RakuActivity$9;
.super Ljava/lang/Object;
.source "RakuActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    .line 215
    iput-object p1, p0, Lde/telekom/epub/ui/manga/RakuActivity$9;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    .line 228
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 218
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 222
    iget-object p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$9;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    # getter for: Lde/telekom/epub/ui/manga/RakuActivity;->suppressWatcher:Z
    invoke-static {p2}, Lde/telekom/epub/ui/manga/RakuActivity;->access$400(Lde/telekom/epub/ui/manga/RakuActivity;)Z

    move-result p2

    if-eqz p2, :cond_9

    return-void

    .line 223
    :cond_9
    iget-object p2, p0, Lde/telekom/epub/ui/manga/RakuActivity$9;->this$0:Lde/telekom/epub/ui/manga/RakuActivity;

    if-nez p1, :cond_10

    const-string p1, ""

    goto :goto_14

    :cond_10
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_14
    # invokes: Lde/telekom/epub/ui/manga/RakuActivity;->onSearchTextChanged(Ljava/lang/String;)V
    invoke-static {p2, p1}, Lde/telekom/epub/ui/manga/RakuActivity;->access$500(Lde/telekom/epub/ui/manga/RakuActivity;Ljava/lang/String;)V

    .line 224
    return-void
.end method
