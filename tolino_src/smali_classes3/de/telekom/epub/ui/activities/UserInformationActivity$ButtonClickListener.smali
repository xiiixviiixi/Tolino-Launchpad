.class Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;
.super Ljava/lang/Object;
.source "UserInformationActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/UserInformationActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/UserInformationActivity;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/UserInformationActivity;Lde/telekom/epub/ui/activities/UserInformationActivity$1;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/UserInformationActivity;)V

    return-void
.end method

.method private executeAction(Ljava/lang/String;)V
    .locals 1

    const-string v0, "de.telekom.epub.intent.ACTION_USER_INFORMATION_ACTIVITY_OPEN_LOGIN"

    .line 32
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 33
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->startLogin()V

    .line 34
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->finish()V

    goto :goto_0

    :cond_0
    const-string v0, "de.telekom.epub.intent.ACTION_USER_INFORMATION_ACTIVITY_OPEN_SHOP"

    .line 35
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 36
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$000(Lde/telekom/epub/ui/activities/UserInformationActivity;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 37
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$100(Lde/telekom/epub/ui/activities/UserInformationActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/utils/ActivitySwitcher;->startShop(Landroid/content/Context;Ljava/lang/String;)V

    .line 39
    :cond_1
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->finish()V

    :cond_2
    :goto_0
    return-void
.end method

.method private startLogin()V
    .locals 4

    .line 57
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    const-class v2, Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 58
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$000(Lde/telekom/epub/ui/activities/UserInformationActivity;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    .line 59
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$100(Lde/telekom/epub/ui/activities/UserInformationActivity;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "com.telekom.epub.application.EXTRA_START_HOME_ACTIVITY_AFTER_LOGIN"

    if-eqz v1, :cond_0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$100(Lde/telekom/epub/ui/activities/UserInformationActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 60
    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 61
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$100(Lde/telekom/epub/ui/activities/UserInformationActivity;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.telekom.epub.application.EXTRA_START_SHOP_ACTIVITY_AFTER_LOGIN"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto :goto_0

    :cond_1
    const-string v1, "de.telekom.epub.intent.EXTRA_BOOLEAN_START_SKOTI_SECTION"

    .line 67
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 69
    :goto_0
    iget-object v1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 46
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$200(Lde/telekom/epub/ui/activities/UserInformationActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 47
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->finish()V

    goto :goto_0

    .line 48
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$300(Lde/telekom/epub/ui/activities/UserInformationActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 49
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$400(Lde/telekom/epub/ui/activities/UserInformationActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->executeAction(Ljava/lang/String;)V

    goto :goto_0

    .line 50
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$500(Lde/telekom/epub/ui/activities/UserInformationActivity;)Lde/telekom/epub/ui/views/TelekomButton;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 51
    iget-object p1, p0, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/UserInformationActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/UserInformationActivity;->access$600(Lde/telekom/epub/ui/activities/UserInformationActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/UserInformationActivity$ButtonClickListener;->executeAction(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method
