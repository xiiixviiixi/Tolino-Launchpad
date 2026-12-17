.class Lde/telekom/epub/reader/ReaderActivity$4;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/ReaderActivity;->onUpdateContentLayer(Landroid/graphics/Bitmap;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/ReaderActivity;

.field final synthetic val$contentImage:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/ReaderActivity;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lde/telekom/epub/reader/ReaderActivity$4;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    iput-object p2, p0, Lde/telekom/epub/reader/ReaderActivity$4;->val$contentImage:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 157
    iget-object v0, p0, Lde/telekom/epub/reader/ReaderActivity$4;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v0}, Lde/telekom/epub/reader/ReaderActivity;->access$400(Lde/telekom/epub/reader/ReaderActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v2, p0, Lde/telekom/epub/reader/ReaderActivity$4;->val$contentImage:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lde/telekom/epub/reader/ReaderActivity$4;->this$0:Lde/telekom/epub/reader/ReaderActivity;

    invoke-static {v2}, Lde/telekom/epub/reader/ReaderActivity;->access$300(Lde/telekom/epub/reader/ReaderActivity;)Landroid/graphics/Bitmap;

    move-result-object v2

    :goto_0
    invoke-direct {v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
