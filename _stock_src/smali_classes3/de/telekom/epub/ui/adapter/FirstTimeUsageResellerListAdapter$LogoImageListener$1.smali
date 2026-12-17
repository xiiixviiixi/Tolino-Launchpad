.class Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener$1;
.super Ljava/lang/Object;
.source "FirstTimeUsageResellerListAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->onCallFinished(Landroid/graphics/Bitmap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;

.field final synthetic val$result:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;

    iput-object p2, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener$1;->val$result:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 56
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;

    iget-object v1, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener$1;->val$result:Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->access$000(Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;Landroid/graphics/Bitmap;)V

    .line 57
    iget-object v0, p0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener$1;->this$1:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;

    iget-object v0, v0, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter$LogoImageListener;->this$0:Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;

    invoke-virtual {v0}, Lde/telekom/epub/ui/adapter/FirstTimeUsageResellerListAdapter;->notifyDataSetChanged()V

    return-void
.end method
