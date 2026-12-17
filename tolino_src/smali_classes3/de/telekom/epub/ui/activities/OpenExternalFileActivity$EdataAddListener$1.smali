.class Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$1;
.super Ljava/lang/Object;
.source "OpenExternalFileActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->onCallFailed(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;

.field final synthetic val$fail:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;Ljava/lang/Throwable;)V
    .locals 0

    .line 504
    iput-object p1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$1;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$1;->val$fail:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 508
    iget-object v0, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$1;->this$1:Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener;->this$0:Lde/telekom/epub/ui/activities/OpenExternalFileActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/OpenExternalFileActivity$EdataAddListener$1;->val$fail:Ljava/lang/Throwable;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/OpenExternalFileActivity;->access$700(Lde/telekom/epub/ui/activities/OpenExternalFileActivity;Ljava/lang/Throwable;)V

    return-void
.end method
