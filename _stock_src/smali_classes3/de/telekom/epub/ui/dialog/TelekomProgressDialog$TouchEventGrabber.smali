.class Lde/telekom/epub/ui/dialog/TelekomProgressDialog$TouchEventGrabber;
.super Landroid/widget/LinearLayout;
.source "TelekomProgressDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/TelekomProgressDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "TouchEventGrabber"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;Landroid/content/Context;)V
    .locals 0

    .line 529
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$TouchEventGrabber;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    .line 530
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 532
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$TouchEventGrabber;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    .line 533
    invoke-direct {p0, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 535
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$TouchEventGrabber;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    .line 536
    invoke-direct {p0, p2, p3, p4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public onInterceptHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
