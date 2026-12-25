.class Lde/telekom/epub/ui/activities/NativeReaderActivity$1;
.super Landroid/util/LruCache;
.source "NativeReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/NativeReaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache<",
        "Ljava/lang/Integer;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/activities/NativeReaderActivity;I)V
    .registers 3

    .line 119
    iput-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$1;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    invoke-direct {p0, p2}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected entryRemoved(ZLjava/lang/Integer;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .registers 5

    .line 129
    if-eqz p3, :cond_17

    if-eq p3, p4, :cond_17

    iget-object p1, p0, Lde/telekom/epub/ui/activities/NativeReaderActivity$1;->this$0:Lde/telekom/epub/ui/activities/NativeReaderActivity;

    # getter for: Lde/telekom/epub/ui/activities/NativeReaderActivity;->coverBitmap:Landroid/graphics/Bitmap;
    invoke-static {p1}, Lde/telekom/epub/ui/activities/NativeReaderActivity;->access$000(Lde/telekom/epub/ui/activities/NativeReaderActivity;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eq p3, p1, :cond_17

    .line 130
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p1

    if-nez p1, :cond_17

    .line 131
    :try_start_12
    invoke-virtual {p3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_16

    goto :goto_17

    :catchall_16
    move-exception p1

    .line 133
    :cond_17
    :goto_17
    return-void
.end method

.method protected bridge synthetic entryRemoved(ZLjava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    .line 119
    check-cast p2, Ljava/lang/Integer;

    check-cast p3, Landroid/graphics/Bitmap;

    check-cast p4, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2, p3, p4}, Lde/telekom/epub/ui/activities/NativeReaderActivity$1;->entryRemoved(ZLjava/lang/Integer;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method protected sizeOf(Ljava/lang/Integer;Landroid/graphics/Bitmap;)I
    .registers 3

    .line 122
    const/4 p1, 0x1

    return p1
.end method

.method protected bridge synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 119
    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lde/telekom/epub/ui/activities/NativeReaderActivity$1;->sizeOf(Ljava/lang/Integer;Landroid/graphics/Bitmap;)I

    move-result p1

    return p1
.end method
