.class Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$AdobeAccountClickAction;
.super Ljava/lang/Object;
.source "AccountMenuActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/activities/BaseActivity$OptionalUpdateCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AdobeAccountClickAction"
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;)V
    .locals 0

    .line 321
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$AdobeAccountClickAction;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$1;)V
    .locals 0

    .line 321
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$AdobeAccountClickAction;-><init>(Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;)V

    return-void
.end method


# virtual methods
.method public executeClickAction()V
    .locals 3

    .line 325
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$AdobeAccountClickAction;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    const-class v2, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 326
    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener$AdobeAccountClickAction;->this$1:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity$ButtonOnClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;

    invoke-virtual {v1, v0}, Lde/telekom/epub/ui/activities/menu/AccountMenuActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
