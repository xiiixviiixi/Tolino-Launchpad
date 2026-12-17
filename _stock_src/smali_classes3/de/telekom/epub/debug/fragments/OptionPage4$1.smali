.class Lde/telekom/epub/debug/fragments/OptionPage4$1;
.super Ljava/lang/Object;
.source "OptionPage4.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage4;->initMitmButton(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/OptionPage4;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage4;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage4$1;->this$0:Lde/telekom/epub/debug/fragments/OptionPage4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 52
    :try_start_0
    invoke-static {}, Landroid/security/KeyChain;->createInstallIntent()Landroid/content/Intent;

    move-result-object p1

    .line 53
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage4$1;->this$0:Lde/telekom/epub/debug/fragments/OptionPage4;

    invoke-virtual {v0}, Lde/telekom/epub/debug/fragments/OptionPage4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "mitmproxy-ca-cert.cer"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 54
    invoke-virtual {v0}, Ljava/io/InputStream;->available()I

    move-result v1

    new-array v1, v1, [B

    .line 55
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    .line 56
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    const-string v0, "CERT"

    .line 57
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[B)Landroid/content/Intent;

    .line 58
    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage4$1;->this$0:Lde/telekom/epub/debug/fragments/OptionPage4;

    invoke-virtual {v0, p1}, Lde/telekom/epub/debug/fragments/OptionPage4;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 60
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method
