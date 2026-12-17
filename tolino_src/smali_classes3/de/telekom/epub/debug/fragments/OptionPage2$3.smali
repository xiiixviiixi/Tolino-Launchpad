.class Lde/telekom/epub/debug/fragments/OptionPage2$3;
.super Ljava/lang/Object;
.source "OptionPage2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage2;->initInstallApk(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field apkIter:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field firstTime:Z

.field final synthetic this$0:Lde/telekom/epub/debug/fragments/OptionPage2;

.field final synthetic val$apkList:Ljava/util/ArrayList;

.field final synthetic val$selectApkPath:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage2;Ljava/util/ArrayList;Landroid/widget/TextView;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$3;->this$0:Lde/telekom/epub/debug/fragments/OptionPage2;

    iput-object p2, p0, Lde/telekom/epub/debug/fragments/OptionPage2$3;->val$apkList:Ljava/util/ArrayList;

    iput-object p3, p0, Lde/telekom/epub/debug/fragments/OptionPage2$3;->val$selectApkPath:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 98
    iput-boolean p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$3;->firstTime:Z

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 101
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$3;->apkIter:Ljava/util/Iterator;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_1

    .line 102
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$3;->val$apkList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$3;->apkIter:Ljava/util/Iterator;

    .line 104
    :cond_1
    iget-boolean p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$3;->firstTime:Z

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    .line 105
    iput-boolean p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$3;->firstTime:Z

    .line 106
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$3;->apkIter:Ljava/util/Iterator;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 108
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$3;->val$selectApkPath:Landroid/widget/TextView;

    iget-object v0, p0, Lde/telekom/epub/debug/fragments/OptionPage2$3;->apkIter:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
