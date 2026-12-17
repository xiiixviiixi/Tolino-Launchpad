.class Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;)V
    .locals 0

    .line 455
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 459
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener$1;->this$1:Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;->access$1100(Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$1200(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/String;)V

    return-void
.end method
