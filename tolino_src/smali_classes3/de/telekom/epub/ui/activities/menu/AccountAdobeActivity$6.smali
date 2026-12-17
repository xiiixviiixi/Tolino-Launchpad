.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$6;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->deleteUserInputFields()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V
    .locals 0

    .line 351
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$6;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 355
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$6;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 356
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$6;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 357
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$6;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method
