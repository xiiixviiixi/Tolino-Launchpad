.class Lde/telekom/epub/ui/activities/HomeActivity$OnAfterAppInitializedListener;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/controller/ControllerApplicationSetup$AfterAppInitializedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/HomeActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnAfterAppInitializedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$OnAfterAppInitializedListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;Lde/telekom/epub/ui/activities/HomeActivity$1;)V
    .locals 0

    .line 272
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HomeActivity$OnAfterAppInitializedListener;-><init>(Lde/telekom/epub/ui/activities/HomeActivity;)V

    return-void
.end method


# virtual methods
.method public initActivityViewsOnAppInitialized(Z)V
    .locals 1

    .line 276
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$OnAfterAppInitializedListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1600(Lde/telekom/epub/ui/activities/HomeActivity;)V

    if-nez p1, :cond_0

    .line 278
    iget-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$OnAfterAppInitializedListener;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {p1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$1700(Lde/telekom/epub/ui/activities/HomeActivity;)V

    :cond_0
    return-void
.end method
