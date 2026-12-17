.class Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog$1;
.super Ljava/lang/Object;
.source "AutomaticPageTurnFunctionality.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->initViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;)V
    .locals 0

    .line 225
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog$1;->this$0:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private validateInput(Landroid/widget/EditText;)Z
    .locals 1

    .line 237
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 238
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "[0-9]+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 228
    iget-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog$1;->this$0:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;

    iget-object p1, p1, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->inputSeconds:Landroid/widget/EditText;

    invoke-direct {p0, p1}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog$1;->validateInput(Landroid/widget/EditText;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 229
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog$1;->this$0:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;

    iget-object v0, v0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->inputSeconds:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefAutoPagingInterval(I)V

    .line 230
    iget-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog$1;->this$0:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;

    invoke-virtual {p1}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->dismiss()V

    goto :goto_0

    .line 232
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog$1;->this$0:Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;

    iget-object p1, p1, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;->inputSeconds:Landroid/widget/EditText;

    const-string v0, "Fehler!"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method
