.class Lde/telekom/epub/debug/fragments/OptionPage1$5;
.super Ljava/lang/Object;
.source "OptionPage1.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage1;->initPmClearButton(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/OptionPage1;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage1;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage1$5;->this$0:Lde/telekom/epub/debug/fragments/OptionPage1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 167
    invoke-static {}, Lde/telekom/epub/utils/Utils;->pm_clear()V

    return-void
.end method
