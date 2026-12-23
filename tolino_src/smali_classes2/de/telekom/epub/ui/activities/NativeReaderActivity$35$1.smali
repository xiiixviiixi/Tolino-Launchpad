.class Lde/telekom/epub/ui/activities/NativeReaderActivity$35$1;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity$35;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$35;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$35;)V
    .registers 2

    .line 2292
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$35$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$35;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 2293
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$35$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$35;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$35;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->injectCustomization()V
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$6100(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    return-void
.end method
