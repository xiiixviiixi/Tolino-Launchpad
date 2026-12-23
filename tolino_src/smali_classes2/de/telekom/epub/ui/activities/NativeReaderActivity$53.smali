.class Lde/telekom/epub/ui/activities/NativeReaderActivity$53;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V
    .registers 2

    .line 3476
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$53;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 3479
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$53;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$53;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->opened:Z
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$1900(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$53;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->applyCurrentStyle()V
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6200(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    .line 3480
    :cond_15
    return-void
.end method
