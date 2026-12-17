.class Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1;
.super Ljava/lang/Object;
.source "AccountHandshakeActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1;)V
    .locals 0

    .line 309
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 313
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 314
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1;->this$2:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;

    new-instance p2, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1$1;

    invoke-direct {p2, p0}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity$RefreshAccessTokenIsFinishListener$1$1;)V

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/menu/AccountHandshakeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
