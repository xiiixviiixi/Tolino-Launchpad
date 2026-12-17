.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$12;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->initCommenViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)V
    .locals 0

    .line 466
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$12;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 468
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$12;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    const-class v1, Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "android.intent.action.VIEW"

    .line 469
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "www.adobe.com"

    .line 470
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 471
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$12;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
