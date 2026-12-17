.class Lde/telekom/epub/ui/activities/HomeActivity$10$1;
.super Ljava/lang/Object;
.source "HomeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/HomeActivity$10;->onInitialized()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/HomeActivity$10;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/HomeActivity$10;)V
    .locals 0

    .line 1191
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HomeActivity$10$1;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1194
    invoke-static {}, Lde/telekom/epub/application/EpubApplicationInitializer;->getInstance()Lde/telekom/epub/application/EpubApplicationInitializer;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/ui/activities/HomeActivity$10$1;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$10;

    iget-object v1, v1, Lde/telekom/epub/ui/activities/HomeActivity$10;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v1}, Lde/telekom/epub/ui/activities/HomeActivity;->access$3200(Lde/telekom/epub/ui/activities/HomeActivity;)Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lde/telekom/epub/application/EpubApplicationInitializer;->removeListener(Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;)V

    .line 1195
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HomeActivity$10$1;->this$1:Lde/telekom/epub/ui/activities/HomeActivity$10;

    iget-object v0, v0, Lde/telekom/epub/ui/activities/HomeActivity$10;->this$0:Lde/telekom/epub/ui/activities/HomeActivity;

    invoke-static {v0}, Lde/telekom/epub/ui/activities/HomeActivity;->access$3300(Lde/telekom/epub/ui/activities/HomeActivity;)V

    return-void
.end method
