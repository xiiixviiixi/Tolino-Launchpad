.class Lde/telekom/epub/ui/activities/AuthorizationActivity$1;
.super Ljava/lang/Object;
.source "AuthorizationActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/AuthorizationActivity;->initHeaderViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/AuthorizationActivity;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$1;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 196
    iget-object p1, p0, Lde/telekom/epub/ui/activities/AuthorizationActivity$1;->this$0:Lde/telekom/epub/ui/activities/AuthorizationActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/AuthorizationActivity;->finish()V

    return-void
.end method
