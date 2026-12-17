.class Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1$1;
.super Ljava/lang/Object;
.source "AccountHandshakeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1;)V
    .locals 0

    .line 314
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1$1;->this$3:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 318
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1$1;->this$3:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1;->val$failure:Ljava/lang/Throwable;

    instance-of v0, v0, Lde/telekom/epub/business/exceptions/network/BackendNoNetworkException;

    if-nez v0, :cond_0

    .line 319
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1$1;->this$3:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->finish()V

    :cond_0
    return-void
.end method
