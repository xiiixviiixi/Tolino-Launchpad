.class Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;
.super Ljava/lang/Object;
.source "HandleUpdateActivity.java"

# interfaces
.implements Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/HandleUpdateActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IsInitializationFinishedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V
    .locals 0

    .line 666
    iput-object p1, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/HandleUpdateActivity;Lde/telekom/epub/ui/activities/HandleUpdateActivity$1;)V
    .locals 0

    .line 666
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;-><init>(Lde/telekom/epub/ui/activities/HandleUpdateActivity;)V

    return-void
.end method


# virtual methods
.method public onInitialized()V
    .locals 2

    .line 670
    iget-object v0, p0, Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;->this$0:Lde/telekom/epub/ui/activities/HandleUpdateActivity;

    new-instance v1, Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener$1;-><init>(Lde/telekom/epub/ui/activities/HandleUpdateActivity$IsInitializationFinishedListener;)V

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/activities/HandleUpdateActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
