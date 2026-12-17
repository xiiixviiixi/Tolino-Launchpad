.class Lde/telekom/epub/debug/fragments/OptionPage3$8;
.super Ljava/lang/Object;
.source "OptionPage3.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage3;->initTouchTestButton(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/OptionPage3;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage3;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$8;->this$0:Lde/telekom/epub/debug/fragments/OptionPage3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 292
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 293
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "de.telekom.epub"

    const-string v3, "de.telekom.epub.ui.activities.TouchPrecisionTestActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 294
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
