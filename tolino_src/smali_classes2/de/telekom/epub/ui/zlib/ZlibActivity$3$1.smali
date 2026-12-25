.class Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;
.super Ljava/lang/Object;
.source "ZlibActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/zlib/ZlibActivity$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/zlib/ZlibActivity$3;)V
    .registers 2

    .line 138
    iput-object p1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 141
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->destroyed:Z
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$100(Lde/telekom/epub/ui/zlib/ZlibActivity;)Z

    move-result v0

    if-eqz v0, :cond_b

    return-void

    .line 142
    :cond_b
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->isSignedIn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_67

    .line 143
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->books:Ljava/util/ArrayList;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$200(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 144
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->actions:Ljava/util/HashMap;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$300(Lde/telekom/epub/ui/zlib/ZlibActivity;)Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 145
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    const/4 v1, 0x0

    # setter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->page:I
    invoke-static {v0, v1}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$402(Lde/telekom/epub/ui/zlib/ZlibActivity;I)I

    .line 146
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->searchStatus:Landroid/widget/TextView;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$500(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 147
    :cond_4a
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->emailInput:Landroid/widget/EditText;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$600(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_67

    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # getter for: Lde/telekom/epub/ui/zlib/ZlibActivity;->emailInput:Landroid/widget/EditText;
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$600(Lde/telekom/epub/ui/zlib/ZlibActivity;)Landroid/widget/EditText;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    iget-object v1, v1, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/zlib/ZlibPrefs;->email(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 149
    :cond_67
    iget-object v0, p0, Lde/telekom/epub/ui/zlib/ZlibActivity$3$1;->this$1:Lde/telekom/epub/ui/zlib/ZlibActivity$3;

    iget-object v0, v0, Lde/telekom/epub/ui/zlib/ZlibActivity$3;->this$0:Lde/telekom/epub/ui/zlib/ZlibActivity;

    # invokes: Lde/telekom/epub/ui/zlib/ZlibActivity;->refreshPanel()V
    invoke-static {v0}, Lde/telekom/epub/ui/zlib/ZlibActivity;->access$700(Lde/telekom/epub/ui/zlib/ZlibActivity;)V

    .line 150
    return-void
.end method
