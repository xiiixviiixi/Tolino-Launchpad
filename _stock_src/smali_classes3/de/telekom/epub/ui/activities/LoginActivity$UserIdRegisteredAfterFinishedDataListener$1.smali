.class Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;)V
    .locals 0

    .line 478
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 482
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LoginActivity$UserIdRegisteredAfterFinishedDataListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$300(Lde/telekom/epub/ui/activities/LoginActivity;)V

    return-void
.end method
