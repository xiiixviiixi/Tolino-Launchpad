.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->updatePasswordDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;

.field final synthetic val$domain:Ljava/lang/String;

.field final synthetic val$extra:Ljava/lang/String;

.field final synthetic val$password:Ljava/lang/String;

.field final synthetic val$username:Ljava/lang/String;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1623
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;

    iput-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;->val$domain:Ljava/lang/String;

    iput-object p3, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;->val$username:Ljava/lang/String;

    iput-object p4, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;->val$password:Ljava/lang/String;

    iput-object p5, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;->val$extra:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 1626
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1627
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;->this$1:Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    iget-object p1, p1, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->apm:Lde/telekom/epub/application/ApplicationPreferencesManager;

    iget-object p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;->val$domain:Ljava/lang/String;

    iget-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;->val$username:Ljava/lang/String;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;->val$password:Ljava/lang/String;

    iget-object v2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$storageInterface$1;->val$extra:Ljava/lang/String;

    invoke-virtual {p1, p2, v0, v1, v2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefBrowserCredential(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
