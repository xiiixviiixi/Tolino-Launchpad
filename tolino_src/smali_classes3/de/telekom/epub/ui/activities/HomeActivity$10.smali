.class Lde/telekom/epub/ui/activities/HomeActivity$10;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/HomeActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity;)V
    .locals 0

    .line 1186
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$10;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInitialized()V
    .locals 2

    .line 1190
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$10;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$3100(Lde/telekom/epub/ui/activities/HomeActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1191
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$10;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/HomeActivity$10$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/HomeActivity$10$1;-><init>(Lde/telekom/epub/ui/activities/HomeActivity$10;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/HomeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
