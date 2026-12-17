.class Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$2;
.super Ljava/lang/Object;
.source "AccountHandshakeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;->onCallFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;)V
    .locals 0

    .line 334
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 338
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->access$700(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;)V

    return-void
.end method
