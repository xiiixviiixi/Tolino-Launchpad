.class Lde/telekom/epub/ui/activities/SearchActivity$3;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SearchActivity;->initInputFieldViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/SearchActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/SearchActivity;)V
    .locals 0

    .line 639
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$3;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 643
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$3;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->access$100(Lde/telekom/epub/ui/activities/SearchActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/SearchActivity;->access$2100(Lde/telekom/epub/ui/activities/SearchActivity;Ljava/lang/String;)V

    return-void
.end method
