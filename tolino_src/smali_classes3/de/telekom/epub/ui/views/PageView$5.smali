.class Lde/telekom/epub/ui/views/PageView$5;
.super Ljava/lang/Object;
.source "PageView.java"

# interfaces
.implements Lde/telekom/epub/ui/views/PageView$PageDrawableFunction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/PageView;->resetDogears()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/PageView;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/PageView;)V
    .locals 0

    .line 1106
    iput-object p1, p0, Lde/telekom/epub/ui/views/PageView$5;->this$0:Lde/telekom/epub/ui/views/PageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lde/telekom/epub/ui/drawable/PageDrawable;)V
    .locals 0

    .line 1110
    invoke-virtual {p1}, Lde/telekom/epub/ui/drawable/PageDrawable;->hideDogear()V

    return-void
.end method
