.class Lde/telekom/epub/application/EPubApplication$2;
.super Ljava/lang/Object;
.source "EPubApplication.java"

# interfaces
.implements Lde/telekom/epub/application/EpubApplicationInitializer$EpubApplicationInitializeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/application/EPubApplication;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/application/EPubApplication;


# direct methods
.method constructor <init>(Lde/telekom/epub/application/EPubApplication;)V
    .locals 0

    .line 554
    iput-object p1, p0, Lde/telekom/epub/application/EPubApplication$2;->this$0:Lde/telekom/epub/application/EPubApplication;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInitialized()V
    .locals 1

    .line 557
    iget-object v0, p0, Lde/telekom/epub/application/EPubApplication$2;->this$0:Lde/telekom/epub/application/EPubApplication;

    invoke-static {v0}, Lde/telekom/epub/application/EPubApplication;->access$300(Lde/telekom/epub/application/EPubApplication;)V

    return-void
.end method
