.class Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;
.super Ljava/lang/Object;
.source "ViewerContextMenuHandler.java"

# interfaces
.implements Lde/telekom/epub/ui/menu/handler/ContextMenuHandlerDictionary$DictionaryRequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DictionaryListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$1;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;-><init>(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)V

    return-void
.end method


# virtual methods
.method public onDictionaryRequestFinished()V
    .locals 1

    .line 36
    iget-object v0, p0, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler$DictionaryListener;->this$0:Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;

    invoke-static {v0}, Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;->access$000(Lde/telekom/epub/ui/handler/ViewerContextMenuHandler;)Lde/telekom/epub/ui/activities/BasicViewerActivity;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->hideProgressDialog()V

    return-void
.end method
