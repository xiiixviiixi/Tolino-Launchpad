.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$2;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;)V
    .locals 0

    .line 270
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 274
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$800(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 275
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$2;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->hideProgressDialog()V

    return-void
.end method
