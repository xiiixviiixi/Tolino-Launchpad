.class Lde/telekom/epub/ui/activities/menu/BrowserActivity$2;
.super Ljava/lang/Object;
.source "BrowserActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/menu/BrowserActivity;->findCommonViews()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/menu/BrowserActivity;)V
    .locals 0

    .line 1136
    iput-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1139
    iget-object p1, p0, Lde/telekom/epub/ui/activities/menu/BrowserActivity$2;->this$0:Lde/telekom/epub/ui/activities/menu/BrowserActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/menu/BrowserActivity;->finish()V

    return-void
.end method
