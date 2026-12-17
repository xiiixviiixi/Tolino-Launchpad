.class Lde/telekom/epub/ui/activities/LoginActivity$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/LoginActivity;->initHeaderViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/LoginActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/LoginActivity;)V
    .locals 0

    .line 640
    iput-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$1;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 644
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$1;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/LoginActivity;->access$1700(Lde/telekom/epub/ui/activities/LoginActivity;)I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 645
    iget-object p1, p0, Lde/telekom/epub/ui/activities/LoginActivity$1;->this$0:Lde/telekom/epub/ui/activities/LoginActivity;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/activities/LoginActivity;->access$1800(Lde/telekom/epub/ui/activities/LoginActivity;Z)V

    :cond_0
    return-void
.end method
