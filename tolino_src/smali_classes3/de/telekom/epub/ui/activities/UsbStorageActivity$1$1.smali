.class Lde/telekom/epub/ui/activities/UsbStorageActivity$1$1;
.super Ljava/lang/Object;
.source "UsbStorageActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/UsbStorageActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/UsbStorageActivity$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/UsbStorageActivity$1;)V
    .locals 0

    .line 526
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/UsbStorageActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 529
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UsbStorageActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/UsbStorageActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/UsbStorageActivity$1;->this$0:Lde/telekom/epub/ui/activities/UsbStorageActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/UsbStorageActivity;->finish()V

    return-void
.end method
