.class final Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Lde/telekom/epub/business/listener/BusinessServiceListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/LoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SyncOldUserMetaDataBusinessListener"
.end annotation


# instance fields
.field private final authorisationCode:Ljava/lang/String;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/String;)V
    .locals 0

    .line 439
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 440
    iput-object p2, p0, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;->authorisationCode:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/String;Lde/telekom/epub/ui/activities/LoginActivity$1;)V
    .locals 0

    .line 434
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;-><init>(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;)Ljava/lang/String;
    .locals 0

    .line 434
    iget-object p0, p0, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;->authorisationCode:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public onCallFailed(Ljava/lang/Throwable;)V
    .locals 2

    .line 446
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SynchrnoizeAllMetaData of old User Listner ::onCallFailed() "

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {v0, p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$100(Lde/telekom/epub/ui/activities/LoginActivity;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCallFinished()V
    .locals 2

    .line 454
    invoke-static {}, Lde/telekom/epub/ui/activities/LoginActivity;->access$000()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sync successful, now login and load metadata of new user"

    invoke-static {v0, v1}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    iget-object v0, p0, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener$1;-><init>(Lde/telekom/epub/ui/activities/LoginActivity$SyncOldUserMetaDataBusinessListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
