.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "SettingsPasswordActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InputClickGestureListener"
.end annotation


# instance fields
.field private currentInput:Landroid/widget/EditText;

.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)V
    .locals 0

    .line 184
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$1;)V
    .locals 0

    .line 184
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;-><init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)V

    return-void
.end method


# virtual methods
.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 191
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->currentInput:Landroid/widget/EditText;

    if-eq p1, v0, :cond_0

    .line 192
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/ui/views/KeyboardView;->checkAndSetRightValues()V

    .line 195
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->currentInput:Landroid/widget/EditText;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$202(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;Landroid/widget/EditText;)Landroid/widget/EditText;

    .line 196
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 197
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 199
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$500(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Lde/telekom/epub/ui/views/KeyboardView;

    move-result-object p1

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/KeyboardView;->setExternalInput(Landroid/widget/EditText;)V

    .line 200
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->access$200(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    const/4 p1, 0x1

    return p1
.end method

.method public setInputView(Landroid/view/View;)V
    .locals 0

    .line 206
    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->currentInput:Landroid/widget/EditText;

    return-void
.end method
