.class Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2$1;
.super Ljava/lang/Object;
.source "CollectionsNewEditActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;)V
    .locals 0

    .line 292
    iput-object p1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 296
    iget-object v0, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 297
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$100(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 298
    iget-object v1, p0, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2$1;->this$1:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity$2;->this$0:Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;->access$100(Lde/telekom/epub/ui/activities/CollectionsNewEditActivity;)Landroid/widget/EditText;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method
