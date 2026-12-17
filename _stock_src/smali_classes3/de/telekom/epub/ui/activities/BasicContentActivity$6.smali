.class Lde/telekom/epub/ui/activities/BasicContentActivity$6;
.super Ljava/lang/Object;
.source "BasicContentActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicContentActivity;->initMainMenuViews(ZLde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

.field final synthetic val$onMainMenuButtonClickListener:Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicContentActivity;Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;)V
    .locals 0

    .line 678
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$6;->this$0:Lde/telekom/epub/ui/activities/BasicContentActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$6;->val$onMainMenuButtonClickListener:Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 681
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicContentActivity$6;->val$onMainMenuButtonClickListener:Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;

    invoke-interface {p1}, Lde/telekom/epub/ui/activities/BasicContentActivity$OnMainMenuButtonClickListener;->onClickedAnyMenuButton()V

    return-void
.end method
