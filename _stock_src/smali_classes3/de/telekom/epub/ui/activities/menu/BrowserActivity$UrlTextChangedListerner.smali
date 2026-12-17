.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlTextChangedListerner;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "UrlTextChangedListerner"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 927
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlTextChangedListerner;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Lde/telekom/epub/ui/activities/menu/BrowserActivity$1;)V
    .locals 0

    .line 927
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlTextChangedListerner;-><init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 932
    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$UrlTextChangedListerner;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->access$300(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
