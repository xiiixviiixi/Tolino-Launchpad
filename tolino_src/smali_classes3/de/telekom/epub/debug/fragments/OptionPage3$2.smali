.class Lde/telekom/epub/debug/fragments/OptionPage3$2;
.super Ljava/lang/Object;
.source "OptionPage3.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/debug/fragments/OptionPage3;->initLogger(Landroid/view/ViewGroup;)V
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

    .line 90
    iput-object p1, p0, Lde/telekom/epub/debug/fragments/OptionPage3$2;->this$0:Lde/telekom/epub/debug/fragments/OptionPage3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 94
    :try_start_0
    invoke-static {}, Lde/telekom/epub/debug/fragments/OptionPage3$LOGger;->endLog()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 96
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method
