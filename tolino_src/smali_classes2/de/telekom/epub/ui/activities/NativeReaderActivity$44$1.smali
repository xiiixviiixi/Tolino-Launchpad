.class Lde/telekom/epub/ui/activities/NativeReaderActivity$44$1;
.super Ljava/lang/Object;
.source "NativeReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity$44;->onShow(Landroid/content/DialogInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$44;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity$44;)V
    .registers 2

    .line 3138
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$44$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$44;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 3139
    iget-object v0, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$44$1;->this$1:Lde/telekom/epub/ui/activities/NativeReaderActivity$44;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/NativeReaderActivity$44;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # invokes: Lde/telekom/epub/ui/activities/NativeReaderActivity;->injectCustomization()V
    invoke-static {v0}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$8300(Lde/telekom/epub/ui/activities/NativeReaderActivity;)V

    return-void
.end method
