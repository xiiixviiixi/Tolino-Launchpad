.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$10;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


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

    .line 439
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$10;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 443
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$10;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 444
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$10;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$1500(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/EditText;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setCursorVisible(Z)V

    const/4 p1, 0x0

    return p1
.end method
