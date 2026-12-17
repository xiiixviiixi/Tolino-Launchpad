.class Lde/telekom/epub/ui/activities/BasicViewerActivity$31;
.super Ljava/lang/Object;
.source "BasicViewerActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/BasicViewerActivity;->openExternalLink(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/BasicViewerActivity;Landroid/net/Uri;)V
    .locals 0

    .line 3755
    iput-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$31;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$31;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3758
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 3759
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefReaderAlwaysOpenExternalLink(Z)V

    .line 3760
    iget-object p1, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$31;->this$0:Lde/telekom/epub/ui/activities/BasicViewerActivity;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/BasicViewerActivity$31;->val$uri:Landroid/net/Uri;

    invoke-virtual {p1, p2}, Lde/telekom/epub/ui/activities/BasicViewerActivity;->openExternalLinkInBrowser(Landroid/net/Uri;)V

    return-void
.end method
