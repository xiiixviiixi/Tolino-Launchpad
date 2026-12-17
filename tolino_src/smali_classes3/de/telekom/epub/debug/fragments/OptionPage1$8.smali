.class Lde/telekom/epub/debug/fragments/OptionPage1$8;
.super Ljava/lang/Object;
.source "OptionPage1.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage1;->initPrintDeviceInfoToSDcard(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/OptionPage1;

.field final synthetic val$viewGroup:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage1;Landroid/view/ViewGroup;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage1$8;->this$0:Lde/telekom/epub/debug/fragments/OptionPage1;

    iput-object p2, p0, Lde/telekom/epub/debug/fragments/OptionPage1$8;->val$viewGroup:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const/4 p1, 0x1

    .line 252
    invoke-static {p1}, Lde/telekom/epub/utils/UtilsDeviceInfo;->printDeviceInfoToSdcard(Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 253
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage1$8;->val$viewGroup:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "Successfully created file at ./tolino"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method
