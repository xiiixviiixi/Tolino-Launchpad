.class Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/HomeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V
    .locals 0

    .line 181
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    return-void
.end method

.method private startAction(Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V
    .locals 2

    .line 205
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lde/telekom/epub/ui/activities/HomeActivity;->alertOptionalUpdateIfAvailable(ZLde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 206
    invoke-interface {p1}, Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;->executeClickAction()V

    :cond_0
    return-void
.end method

.method private startScreen(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)V"
        }
    .end annotation

    .line 211
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 212
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/activities/HomeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 185
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$400(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eq p1, v0, :cond_4

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$500(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 188
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$700(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 189
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/HomeActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Detected main Menu button press on Homescreen"

    invoke-static {p1, v0}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logStart(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    const-class p1, Lde/telekom/epub/ui/activities/menu/MenuActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->startScreen(Ljava/lang/Class;)V

    goto :goto_1

    .line 191
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$800(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/view/View;

    move-result-object v0

    if-ne p1, v0, :cond_2

    .line 194
    const-class p1, Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->startScreen(Ljava/lang/Class;)V

    goto :goto_1

    .line 195
    :cond_2
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$900(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-ne p1, v0, :cond_3

    .line 196
    new-instance p1, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1000(Lde/telekom/epub/ui/activities/HomeActivity;)Z

    move-result v1

    invoke-direct {p1, v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$StartShopAction;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    .line 197
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->startAction(Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V

    goto :goto_1

    .line 198
    :cond_3
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1100(Lde/telekom/epub/ui/activities/HomeActivity;)Landroid/widget/Button;

    move-result-object v0

    if-ne p1, v0, :cond_5

    .line 199
    new-instance p1, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lde/telekom/epub/ui/activities/BaseActivity$StartLoginAction;-><init>(Lde/telekom/epub/ui/activities/BaseActivity;Z)V

    .line 200
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->startAction(Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;)V

    goto :goto_1

    .line 186
    :cond_4
    :goto_0
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/HomeActivity;->LOG_TAG:Ljava/lang/String;

    const-string v0, "Detected go to library press on Homescreen"

    invoke-static {p1, v0}, Lde/telekom/epub/utils/wifi/PerformanceLoggerUtil;->logStart(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$ButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$600(Lde/telekom/epub/ui/activities/HomeActivity;)V

    :cond_5
    :goto_1
    return-void
.end method
