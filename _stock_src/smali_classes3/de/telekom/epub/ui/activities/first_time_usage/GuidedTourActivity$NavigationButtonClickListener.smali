.class Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;
.super Ljava/lang/Object;
.source "GuidedTourActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NavigationButtonClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$1;)V
    .locals 0

    .line 106
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;-><init>(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 110
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->access$200(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 111
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->access$300(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V

    goto :goto_0

    .line 112
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->access$400(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 113
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->access$500(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V

    goto :goto_0

    .line 114
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->access$600(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 115
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->access$700(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 116
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->finish()V

    goto :goto_0

    .line 118
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity$NavigationButtonClickListener;->this$0:Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;->access$800(Lde/telekom/epub/ui/activities/first_time_usage/GuidedTourActivity;)V

    :cond_3
    :goto_0
    return-void
.end method
