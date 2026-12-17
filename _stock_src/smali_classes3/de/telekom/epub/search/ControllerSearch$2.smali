.class Lde/telekom/epub/search/ControllerSearch$2;
.super Ljava/lang/Object;
.source "ControllerSearch.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/search/ControllerSearch;-><init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/search/ControllerSearch;


# direct methods
.method constructor <init>(Lde/telekom/epub/search/ControllerSearch;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lde/telekom/epub/search/ControllerSearch$2;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x3

    if-ne p2, p1, :cond_0

    .line 80
    iget-object p1, p0, Lde/telekom/epub/search/ControllerSearch$2;->this$0:Lde/telekom/epub/search/ControllerSearch;

    invoke-static {p1}, Lde/telekom/epub/search/ControllerSearch;->access$100(Lde/telekom/epub/search/ControllerSearch;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
