.class Lde/telekom/epub/ui/activities/SearchActivity$1;
.super Ljava/lang/Object;
.source "SearchActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/SearchActivity;->initCommonViews()V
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

    .line 603
    iput-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$1;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 607
    iget-object p1, p0, Lde/telekom/epub/ui/activities/SearchActivity$1;->this$0:Lde/telekom/epub/ui/activities/SearchActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/SearchActivity;->finish()V

    return-void
.end method
