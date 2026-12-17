.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$1;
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

    .line 241
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    .line 245
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v1, 0x7f0e01b6

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 246
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v1, 0x7f0e0455

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 247
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;

    iget-object v2, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v1, 0x7f0e0457

    .line 254
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$1$1;

    invoke-direct {v8, p0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$1$1;-><init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$1;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    .line 248
    invoke-static/range {v2 .. v11}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 262
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1$1;->this$1:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$1;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    .line 263
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method
