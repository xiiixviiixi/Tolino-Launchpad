.class Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;
.super Ljava/lang/Object;
.source "TimeDateDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/TimeDateDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CloseAndSaveAction"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;Lde/telekom/epub/ui/dialog/TimeDateDialog$1;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;-><init>(Lde/telekom/epub/ui/dialog/TimeDateDialog;)V

    return-void
.end method

.method private resetAppTimestamps()V
    .locals 3

    .line 65
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setLastReaderOpenAttempt(J)V

    .line 66
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefCTMDay(I)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 37
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$000(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/KeyboardView;->checkAndSetRightValues()V

    .line 38
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$100(Lde/telekom/epub/ui/dialog/TimeDateDialog;ZZ)V

    .line 39
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    .line 41
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$200(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 42
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$300(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sub-int/2addr v0, v1

    const/4 v1, 0x2

    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 43
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$400(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x5

    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 44
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$500(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0xb

    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 45
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-static {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->access$600(Lde/telekom/epub/ui/dialog/TimeDateDialog;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0xc

    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->set(II)V

    .line 46
    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    .line 48
    div-long v2, v0, v2

    const-wide/32 v4, 0x7fffffff

    cmp-long p1, v2, v4

    if-gez p1, :cond_0

    .line 49
    invoke-static {v0, v1}, Landroid/os/SystemClock;->setCurrentTimeMillis(J)Z

    .line 51
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;->resetAppTimestamps()V

    .line 52
    iget-object p1, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->dismiss()V

    .line 55
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "android.intent.action.EINK_REFRESH"

    .line 56
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 57
    iget-object v0, p0, Lde/telekom/epub/ui/dialog/TimeDateDialog$CloseAndSaveAction;->this$0:Lde/telekom/epub/ui/dialog/TimeDateDialog;

    invoke-virtual {v0}, Lde/telekom/epub/ui/dialog/TimeDateDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
