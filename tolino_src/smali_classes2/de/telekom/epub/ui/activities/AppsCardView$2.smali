.class Lde/telekom/epub/ui/activities/AppsCardView$2;
.super Ljava/lang/Object;
.source "AppsCardView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AppsCardView;->build(Landroid/content/Context;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$state:Lde/telekom/epub/ui/activities/AppsCardView$PageState;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AppsCardView$PageState;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 222
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AppsCardView$2;->val$state:Lde/telekom/epub/ui/activities/AppsCardView$PageState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 225
    iget-object v0, p0, Lde/telekom/epub/ui/activities/AppsCardView$2;->val$state:Lde/telekom/epub/ui/activities/AppsCardView$PageState;

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/AppsCardView$PageState;->goPrev()V

    .line 226
    return-void
.end method
