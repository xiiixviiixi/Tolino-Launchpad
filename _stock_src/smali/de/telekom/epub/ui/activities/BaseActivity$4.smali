.class Lde/telekom/epub/ui/activities/BaseActivity$4;
.super Ljava/lang/Object;
.source "BaseActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BaseActivity;->showErrorDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BaseActivity;

.field final synthetic val$errorDialog:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BaseActivity;Landroid/app/Dialog;)V
    .locals 0

    .line 1349
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BaseActivity$4;->this$0:Lde/telekom/epub/ui/activities/BaseActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BaseActivity$4;->val$errorDialog:Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1353
    iget-object v0, p0, Lde/telekom/epub/ui/activities/BaseActivity$4;->val$errorDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
