.class Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener$1;
.super Ljava/lang/Object;
.source "SettingsPasswordActivity.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->onPagingKeyboardInputEntered(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;

.field final synthetic val$password:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;Ljava/lang/String;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener$1;->val$password:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Boolean;
    .locals 2

    .line 93
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener$1;->this$1:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener;->this$0:Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener$1;->val$password:Ljava/lang/String;

    invoke-static {v0, v1}, Lde/telekom/epub/utils/reflection/ReflectionUtil;->lockPatternUtilCls_checkPassword(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 90
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/menu/settings/SettingsPasswordActivity$EnterKeyBoardListener$1;->call()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
