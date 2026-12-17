.class Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$9;
.super Ljava/lang/Object;
.source "AccountAdobeActivity.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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

    .line 428
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$9;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    .line 433
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity$9;->this$0:Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;->access$800(Lde/telekom/epub/ui/activities/menu/AccountAdobeActivity;)Landroid/widget/Button;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Button;->performClick()Z

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
