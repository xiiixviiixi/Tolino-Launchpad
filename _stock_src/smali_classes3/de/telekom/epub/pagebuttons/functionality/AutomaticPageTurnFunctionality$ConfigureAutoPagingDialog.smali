.class public Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;
.super Lde/telekom/epub/ui/dialog/TelekomReaderDialog;
.source "AutomaticPageTurnFunctionality.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConfigureAutoPagingDialog"
.end annotation


# instance fields
.field context:Landroid/content/Context;

.field inputSeconds:Landroid/widget/EditText;

.field submit:Landroid/widget/Button;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 193
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;-><init>(Landroid/content/Context;)V

    .line 194
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->context:Landroid/content/Context;

    return-void
.end method

.method private initViews()V
    .locals 2

    const v0, 0x7f08039a

    .line 222
    invoke-virtual {p0, v0}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->inputSeconds:Landroid/widget/EditText;

    const v0, 0x7f080638

    .line 224
    invoke-virtual {p0, v0}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->submit:Landroid/widget/Button;

    .line 225
    new-instance v1, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog$1;-><init>(Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 202
    invoke-super {p0, p1}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 203
    invoke-virtual {p0, p1}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->requestWindowFeature(I)Z

    const p1, 0x7f0b0066

    .line 204
    invoke-virtual {p0, p1}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->setContentView(I)V

    .line 206
    invoke-direct {p0}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->initViews()V

    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 3

    .line 249
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->onDetachedFromWindow()V

    .line 251
    invoke-virtual {p0}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "enableSuspend"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public show()V
    .locals 3

    .line 214
    invoke-super {p0}, Lde/telekom/epub/ui/dialog/TelekomReaderDialog;->show()V

    .line 215
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.EINK_REFRESH"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
