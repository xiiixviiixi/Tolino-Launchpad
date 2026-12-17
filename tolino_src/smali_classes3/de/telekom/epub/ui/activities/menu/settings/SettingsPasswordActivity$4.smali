.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$4;
.super Ljava/lang/Object;
.source "SettingsPasswordActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;->initCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

.field final synthetic val$gestureScanner:Landroid/view/GestureDetector;

.field final synthetic val$inputClickGestureListener:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;Landroid/view/GestureDetector;)V
    .locals 0

    .line 312
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$4;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$4;->val$inputClickGestureListener:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$4;->val$gestureScanner:Landroid/view/GestureDetector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 316
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$4;->val$inputClickGestureListener:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$InputClickGestureListener;->setInputView(Landroid/view/View;)V

    .line 317
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$4;->val$gestureScanner:Landroid/view/GestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method
