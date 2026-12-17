.class Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;
.super Ljava/lang/Object;
.source "TelekomProgressDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/TelekomProgressDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "BooleanHolder"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

.field public value:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/dialog/TelekomProgressDialog;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;->this$0:Lde/telekom/epub/ui/dialog/TelekomProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 81
    iput-boolean p1, p0, Lde/telekom/epub/ui/dialog/TelekomProgressDialog$BooleanHolder;->value:Z

    return-void
.end method
