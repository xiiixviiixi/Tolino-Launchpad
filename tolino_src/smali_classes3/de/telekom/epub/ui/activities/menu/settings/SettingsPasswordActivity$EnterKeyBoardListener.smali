.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;
.super Ljava/lang/Object;
.source "SettingsPasswordActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/KeyboardView$PagingKeyboardEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "EnterKeyBoardListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$1;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)V

    return-void
.end method

.method private showPasswordMissmatchingDialog()V
    .locals 10

    .line 153
    new-instance v6, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener$2;

    invoke-direct {v6, p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener$2;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;)V

    .line 161
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    const v1, 0x7f0e01b6

    .line 162
    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    const v3, 0x7f0e01a8

    .line 163
    invoke-virtual {v2, v3}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    const v4, 0x7f0e0181

    .line 164
    invoke-virtual {v3, v4}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 161
    invoke-static/range {v0 .. v9}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 165
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    .line 166
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method

.method private showPasswordWrongDialog()V
    .locals 12

    .line 172
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    const v1, 0x7f0e01b6

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 173
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    const v1, 0x7f0e01a9

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 174
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    const v1, 0x7f0e0181

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 175
    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v2 .. v11}, Lde/telekom/epub/ui/dialog/DialogFactory;->createSingleButtonDialog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;ZZLandroid/content/DialogInterface$OnClickListener;)Landroid/app/Dialog;

    move-result-object v0

    .line 178
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-virtual {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_0

    .line 179
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_0
    return-void
.end method


# virtual methods
.method public onPagingKeyboardCanceled()V
    .locals 0

    return-void
.end method

.method public onPagingKeyboardInputEntered(I)V
    .locals 5

    .line 74
    invoke-static {}, Lde/telekom/epub/application/ApplicationEnviromentProperties;->isDebugMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$300()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onPagingKeyboardInputEntered(): keyboardInput = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    :cond_0
    invoke-static {}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$300()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "1: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " 2: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object v0

    const/4 v1, 0x1

    if-ne p1, v0, :cond_6

    .line 79
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)I

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)I

    move-result p1

    if-ne p1, v1, :cond_1

    goto/16 :goto_1

    .line 85
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)I

    move-result p1

    const/4 v0, 0x2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_2

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)I

    move-result p1

    if-ne p1, v0, :cond_a

    .line 86
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 89
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    .line 90
    new-instance v4, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener$1;

    invoke-direct {v4, p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener$1;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;Ljava/lang/String;)V

    .line 97
    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p1

    const/4 v4, 0x0

    .line 100
    :try_start_0
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 104
    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 102
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 106
    :goto_0
    invoke-interface {v3}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    if-eqz v4, :cond_4

    .line 109
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)I

    move-result p1

    if-ne p1, v2, :cond_3

    .line 111
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->lockPatternUtilCls_clearLock(Landroid/content/Context;)V

    .line 112
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->finish()V

    goto/16 :goto_2

    .line 113
    :cond_3
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)I

    move-result p1

    if-ne p1, v0, :cond_a

    .line 114
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1, v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$402(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;I)I

    .line 115
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$600(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)V

    return-void

    .line 119
    :cond_4
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->showPasswordWrongDialog()V

    goto/16 :goto_2

    .line 80
    :cond_5
    :goto_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/KeyboardView;->setExternalInput(Landroid/widget/EditText;)V

    .line 81
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$202(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;Landroid/widget/EditText;)Landroid/widget/EditText;

    .line 82
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 83
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 84
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    goto/16 :goto_2

    .line 123
    :cond_6
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)I

    move-result p1

    const/4 v0, -0x1

    const-string v2, "successful"

    if-nez p1, :cond_8

    .line 124
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 125
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 126
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {v1, p1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->lockPatternUtilCls_saveLockPassword(Landroid/content/Context;Ljava/lang/String;)V

    .line 128
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v1, "saved"

    .line 129
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 130
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-virtual {v1, v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->setResult(ILandroid/content/Intent;)V

    .line 131
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->finish()V

    goto :goto_2

    .line 133
    :cond_7
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->showPasswordMissmatchingDialog()V

    goto :goto_2

    .line 135
    :cond_8
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$400(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)I

    move-result p1

    if-ne p1, v1, :cond_a

    .line 136
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$100(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 137
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$000(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 138
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {v1, p1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->lockPatternUtilCls_saveLockPassword(Landroid/content/Context;Ljava/lang/String;)V

    .line 140
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v1, "changed"

    .line 141
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 142
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-virtual {v1, v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->setResult(ILandroid/content/Intent;)V

    .line 143
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->finish()V

    goto :goto_2

    .line 145
    :cond_9
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->showPasswordMissmatchingDialog()V

    :cond_a
    :goto_2
    return-void
.end method
