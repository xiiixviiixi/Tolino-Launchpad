.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StandardDialogClickListener"
.end annotation


# instance fields
.field private finishOnClick:Z

.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;


# direct methods
.method public constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;Z)V
    .locals 0

    .line 969
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 966
    iput-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;->finishOnClick:Z

    .line 970
    iput-boolean p2, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;->finishOnClick:Z

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 976
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 977
    iget-boolean p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;->finishOnClick:Z

    if-eqz p1, :cond_0

    .line 978
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$StandardDialogClickListener;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->finish()V

    :cond_0
    return-void
.end method
