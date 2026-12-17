.class Lde/telekom/epub/debug/fragments/OptionPage2$1;
.super Ljava/lang/Object;
.source "OptionPage2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage2;->initTriggerCrashButton(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/debug/fragments/OptionPage2;


# direct methods
.method constructor <init>(Lde/telekom/epub/debug/fragments/OptionPage2;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage2$1;->this$0:Lde/telekom/epub/debug/fragments/OptionPage2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 43
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "crash test dummy"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
