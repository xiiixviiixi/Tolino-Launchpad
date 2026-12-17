.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->checkAdobeId()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

.field final synthetic val$adobeId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;Ljava/lang/String;)V
    .locals 0

    .line 300
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->val$adobeId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 304
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->getStringProductName()Ljava/lang/String;

    move-result-object v0

    .line 305
    invoke-static {}, Lde/telekom/epub/dom/rmsdk/util/RmsdkHelper;->isAdobeIdSet()Z

    move-result v1

    const/4 v2, 0x1

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    .line 306
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$900(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v6, 0x7f0e044e

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v4

    invoke-virtual {v5, v6, v2}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 308
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$300(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 309
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->val$adobeId:Ljava/lang/String;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$302(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 312
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1000(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->val$adobeId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 315
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1200(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 316
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 318
    :cond_1
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$900(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/TextView;

    move-result-object v1

    iget-object v5, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const v6, 0x7f0e044f

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v0, v7, v4

    aput-object v0, v7, v2

    invoke-virtual {v5, v6, v7}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 321
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1400(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 322
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 323
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1100(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 324
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1200(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 325
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$3;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1300(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method
