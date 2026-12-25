.class Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2$1;
.super Ljava/lang/Object;
.source "ZlibSettingsDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;->onDismiss()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;

.field final synthetic val$cb:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 85
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2;

    iput-object p2, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2$1;->val$cb:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 88
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibSettingsDialog$2$1;->val$cb:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 89
    return-void
.end method
