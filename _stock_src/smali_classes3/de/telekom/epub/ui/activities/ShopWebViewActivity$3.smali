.class Lde/telekom/epub/ui/activities/ShopWebViewActivity$3;
.super Ljava/lang/Object;
.source "ShopWebViewActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/activities/ShopWebViewActivity;->showExceptionDialog(Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/ShopWebViewActivity;)V
    .locals 0

    .line 792
    iput-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$3;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 796
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 797
    iget-object p1, p0, Lde/telekom/epub/ui/activities/ShopWebViewActivity$3;->this$0:Lde/telekom/epub/ui/activities/ShopWebViewActivity;

    invoke-virtual {p1}, Lde/telekom/epub/ui/activities/ShopWebViewActivity;->finish()V

    return-void
.end method
