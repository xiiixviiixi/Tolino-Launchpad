.class Lde/telekom/epub/debug/ClickBotDialog$2;
.super Ljava/lang/Object;
.source "ClickBotDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/ClickBotDialog;->initClickerBot()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field amount:I

.field delay:J

.field final synthetic this$0:Lde/telekom/epub/debug/ClickBotDialog;

.field x:I

.field y:I


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/ClickBotDialog;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->this$0:Lde/telekom/epub/debug/ClickBotDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private validateInput()Z
    .locals 6

    .line 62
    iget-object v0, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->this$0:Lde/telekom/epub/debug/ClickBotDialog;

    const v1, 0x7f080179

    invoke-virtual {v0, v1}, Lde/telekom/epub/debug/ClickBotDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 63
    iget-object v1, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->this$0:Lde/telekom/epub/debug/ClickBotDialog;

    const v2, 0x7f08017a

    invoke-virtual {v1, v2}, Lde/telekom/epub/debug/ClickBotDialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 64
    iget-object v2, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->this$0:Lde/telekom/epub/debug/ClickBotDialog;

    const v3, 0x7f080178

    invoke-virtual {v2, v3}, Lde/telekom/epub/debug/ClickBotDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 65
    iget-object v3, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->this$0:Lde/telekom/epub/debug/ClickBotDialog;

    const v4, 0x7f080176

    invoke-virtual {v3, v4}, Lde/telekom/epub/debug/ClickBotDialog;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 67
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    if-lez v4, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1

    .line 68
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->x:I

    .line 69
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->y:I

    .line 70
    iget v0, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->x:I

    if-lez v0, :cond_1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget v0, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->y:I

    if-lez v0, :cond_1

    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 73
    :cond_0
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->amount:I

    .line 74
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->delay:J

    const/4 v0, 0x1

    return v0

    :cond_1
    :goto_0
    return v5
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 51
    :try_start_0
    iget-object p1, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->this$0:Lde/telekom/epub/debug/ClickBotDialog;

    invoke-virtual {p1}, Lde/telekom/epub/debug/ClickBotDialog;->cancel()V

    .line 52
    invoke-direct {p0}, Lde/telekom/epub/debug/ClickBotDialog$2;->validateInput()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 53
    iget-object p1, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->this$0:Lde/telekom/epub/debug/ClickBotDialog;

    invoke-static {p1}, Lde/telekom/epub/debug/ClickBotDialog;->access$000(Lde/telekom/epub/debug/ClickBotDialog;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-static {p1}, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->getInstance(Landroid/app/Activity;)Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;

    move-result-object v0

    iget v1, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->x:I

    iget v2, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->y:I

    iget v3, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->amount:I

    iget-wide v4, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->delay:J

    invoke-virtual/range {v0 .. v5}, Lde/telekom/epub/debug/ClickBotDialog$ClickerBot;->startClicker(IIIJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 56
    iget-object v0, p0, Lde/telekom/epub/debug/ClickBotDialog$2;->this$0:Lde/telekom/epub/debug/ClickBotDialog;

    invoke-virtual {v0}, Lde/telekom/epub/debug/ClickBotDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "click bot has crashed"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 57
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
