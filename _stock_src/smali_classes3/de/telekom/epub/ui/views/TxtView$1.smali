.class Lde/telekom/epub/ui/views/TxtView$1;
.super Landroid/os/AsyncTask;
.source "TxtView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/TxtView;->formatAndUpdateTextAsync(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field paddingBottom:I

.field paddingLeft:I

.field paddingRight:I

.field paddingTop:I

.field final synthetic this$0:Lde/telekom/epub/ui/views/TxtView;

.field final synthetic val$showProgressDialog:Z


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/TxtView;Z)V
    .locals 0

    .line 180
    iput-object p1, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    iput-boolean p2, p0, Lde/telekom/epub/ui/views/TxtView$1;->val$showProgressDialog:Z

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 180
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TxtView$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 13

    .line 189
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 190
    sget-object p1, Lde/telekom/epub/ui/views/TxtView;->TEXT_BUFFER_MONITOR:Ljava/lang/Object;

    monitor-enter p1

    .line 191
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$000(Lde/telekom/epub/ui/views/TxtView;)Ljava/lang/StringBuffer;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$000(Lde/telekom/epub/ui/views/TxtView;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 194
    :cond_0
    invoke-static {}, Lde/telekom/epub/ui/views/TxtView;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v2, "txtview async task background started."

    invoke-static {v0, v2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$200(Lde/telekom/epub/ui/views/TxtView;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget v2, p0, Lde/telekom/epub/ui/views/TxtView$1;->paddingLeft:I

    sub-int/2addr v0, v2

    iget v2, p0, Lde/telekom/epub/ui/views/TxtView$1;->paddingRight:I

    sub-int v6, v0, v2

    .line 196
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$200(Lde/telekom/epub/ui/views/TxtView;)Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    iget v2, p0, Lde/telekom/epub/ui/views/TxtView$1;->paddingTop:I

    sub-int/2addr v0, v2

    iget v2, p0, Lde/telekom/epub/ui/views/TxtView$1;->paddingBottom:I

    sub-int/2addr v0, v2

    .line 197
    new-instance v5, Landroid/text/TextPaint;

    invoke-direct {v5}, Landroid/text/TextPaint;-><init>()V

    .line 198
    iget-object v2, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v2}, Lde/telekom/epub/ui/views/TxtView;->access$300(Lde/telekom/epub/ui/views/TxtView;)F

    move-result v2

    float-to-double v2, v2

    invoke-static {}, Lde/telekom/epub/application/Globals;->getFontSizeScaleFactor()D

    move-result-wide v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v7

    .line 199
    :try_start_1
    invoke-static {}, Lde/telekom/epub/ui/views/TxtView;->access$100()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "textSize="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    double-to-float v2, v2

    .line 200
    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 201
    iget-object v2, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v2}, Lde/telekom/epub/ui/views/TxtView;->access$400(Lde/telekom/epub/ui/views/TxtView;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 202
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    .line 203
    iget-object v3, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v3}, Lde/telekom/epub/ui/views/TxtView;->access$500(Lde/telekom/epub/ui/views/TxtView;)Lde/telekom/epub/ui/utils/DocumentFontSettings;

    move-result-object v3

    invoke-virtual {v3}, Lde/telekom/epub/ui/utils/DocumentFontSettings;->getTextAlignType()Lde/telekom/epub/ui/types/TextAlignType;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 205
    sget-object v4, Lde/telekom/epub/ui/types/TextAlignType;->LEFT:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v4, v3}, Lde/telekom/epub/ui/types/TextAlignType;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 206
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    goto :goto_0

    .line 207
    :cond_1
    sget-object v4, Lde/telekom/epub/ui/types/TextAlignType;->CENTER:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v4, v3}, Lde/telekom/epub/ui/types/TextAlignType;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 208
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    goto :goto_0

    .line 209
    :cond_2
    sget-object v4, Lde/telekom/epub/ui/types/TextAlignType;->RIGHT:Lde/telekom/epub/ui/types/TextAlignType;

    invoke-virtual {v4, v3}, Lde/telekom/epub/ui/types/TextAlignType;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 210
    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    :goto_0
    move-object v7, v2

    const/4 v2, 0x0

    const/4 v11, 0x1

    .line 214
    :try_start_2
    new-instance v12, Landroid/text/StaticLayout;

    iget-object v3, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v3}, Lde/telekom/epub/ui/views/TxtView;->access$000(Lde/telekom/epub/ui/views/TxtView;)Ljava/lang/StringBuffer;

    move-result-object v4

    iget-object v3, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    .line 215
    invoke-static {v3}, Lde/telekom/epub/ui/views/TxtView;->access$600(Lde/telekom/epub/ui/views/TxtView;)F

    move-result v8

    const v9, 0x3f99999a    # 1.2f

    const/4 v10, 0x0

    move-object v3, v12

    invoke-direct/range {v3 .. v10}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    .line 217
    invoke-virtual {v12}, Landroid/text/StaticLayout;->getHeight()I

    move-result v3

    if-le v3, v0, :cond_4

    const/4 v3, 0x1

    goto :goto_1

    :cond_4
    const/4 v3, 0x0

    .line 219
    :goto_1
    iget-object v4, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v4, v5}, Lde/telekom/epub/ui/views/TxtView;->access$702(Lde/telekom/epub/ui/views/TxtView;Ljava/util/List;)Ljava/util/List;

    if-eqz v3, :cond_5

    .line 222
    invoke-virtual {v12, v2}, Landroid/text/StaticLayout;->getLineBottom(I)I

    move-result v3

    .line 223
    invoke-virtual {v12}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v4

    int-to-float v0, v0

    int-to-float v3, v3

    div-float/2addr v0, v3

    float-to-double v5, v0

    .line 224
    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v0, v5

    add-int/lit8 v0, v0, -0x1

    int-to-float v3, v4

    int-to-float v5, v0

    div-float/2addr v3, v5

    float-to-double v5, v3

    .line 226
    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v3, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_2
    if-ge v5, v3, :cond_8

    add-int/lit8 v5, v5, 0x1

    mul-int v7, v0, v5

    sub-int/2addr v7, v11

    add-int/lit8 v8, v4, -0x1

    .line 230
    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-virtual {v12, v7}, Landroid/text/StaticLayout;->getLineEnd(I)I

    move-result v7

    .line 232
    new-instance v8, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iget-object v9, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    .line 233
    invoke-static {v9}, Lde/telekom/epub/ui/views/TxtView;->access$000(Lde/telekom/epub/ui/views/TxtView;)Ljava/lang/StringBuffer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuffer;->length()I

    move-result v9

    sub-int/2addr v9, v11

    .line 232
    invoke-static {v7, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-direct {v8, v6, v9}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 234
    iget-object v6, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v6}, Lde/telekom/epub/ui/views/TxtView;->access$700(Lde/telekom/epub/ui/views/TxtView;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v6, v7

    goto :goto_2

    .line 238
    :cond_5
    new-instance v0, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v4}, Lde/telekom/epub/ui/views/TxtView;->access$000(Lde/telekom/epub/ui/views/TxtView;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v11

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 239
    iget-object v3, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v3}, Lde/telekom/epub/ui/views/TxtView;->access$700(Lde/telekom/epub/ui/views/TxtView;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 242
    :try_start_3
    invoke-static {}, Lde/telekom/epub/ui/views/TxtView;->access$100()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Exceeded reserved memory size during txt text format change."

    invoke-static {v3, v4, v0}, Lde/telekom/epub/application/exception/LogUtils;->logErrorMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 244
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$800(Lde/telekom/epub/ui/views/TxtView;)Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 245
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$800(Lde/telekom/epub/ui/views/TxtView;)Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;->onOutOfMemoryErrorOccurred()V

    .line 247
    :cond_6
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    iget-object v3, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v3}, Lde/telekom/epub/ui/views/TxtView;->access$1000(Lde/telekom/epub/ui/views/TxtView;)Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v3}, Lde/telekom/epub/ui/views/TxtView;->access$800(Lde/telekom/epub/ui/views/TxtView;)Lde/telekom/epub/ui/activities/TxtViewerActivity$OnFatalErrorOccurredListener;

    move-result-object v3

    if-nez v3, :cond_7

    const/4 v2, 0x1

    :cond_7
    invoke-static {v0, v2}, Lde/telekom/epub/ui/views/TxtView;->access$902(Lde/telekom/epub/ui/views/TxtView;Z)Z

    .line 249
    :cond_8
    :goto_3
    invoke-static {}, Lde/telekom/epub/ui/views/TxtView;->access$100()Ljava/lang/String;

    move-result-object v0

    const-string v2, "txtview async task background finished."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    monitor-exit p1

    return-object v1

    .line 192
    :cond_9
    :goto_4
    monitor-exit p1

    return-object v1

    :catchall_0
    move-exception v0

    .line 250
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_6

    :goto_5
    throw v0

    :goto_6
    goto :goto_5
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 180
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/views/TxtView$1;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 1

    .line 257
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/TxtView;->access$900(Lde/telekom/epub/ui/views/TxtView;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 258
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/TxtView;->access$1100(Lde/telekom/epub/ui/views/TxtView;)V

    .line 259
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/TxtView;->access$1200(Lde/telekom/epub/ui/views/TxtView;)I

    move-result v0

    invoke-virtual {p1, v0}, Lde/telekom/epub/ui/views/TxtView;->navigateToIndex(I)V

    .line 263
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lde/telekom/epub/ui/views/TxtView;->access$902(Lde/telekom/epub/ui/views/TxtView;Z)Z

    .line 264
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lde/telekom/epub/ui/views/TxtView;->access$1302(Lde/telekom/epub/ui/views/TxtView;Z)Z

    .line 265
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {p1, v0}, Lde/telekom/epub/ui/views/TxtView;->access$1002(Lde/telekom/epub/ui/views/TxtView;Z)Z

    .line 266
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/TxtView;->access$1400(Lde/telekom/epub/ui/views/TxtView;)Lde/telekom/epub/ui/views/TxtView$TxtViewListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 267
    iget-object p1, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {p1}, Lde/telekom/epub/ui/views/TxtView;->access$1400(Lde/telekom/epub/ui/views/TxtView;)Lde/telekom/epub/ui/views/TxtView$TxtViewListener;

    move-result-object p1

    invoke-interface {p1}, Lde/telekom/epub/ui/views/TxtView$TxtViewListener;->onDocumentLoadingFinished()V

    :cond_1
    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 274
    iget-boolean v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->val$showProgressDialog:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$1400(Lde/telekom/epub/ui/views/TxtView;)Lde/telekom/epub/ui/views/TxtView$TxtViewListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 275
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$1400(Lde/telekom/epub/ui/views/TxtView;)Lde/telekom/epub/ui/views/TxtView$TxtViewListener;

    move-result-object v0

    invoke-interface {v0}, Lde/telekom/epub/ui/views/TxtView$TxtViewListener;->onDocumentLoadingStarts()V

    .line 277
    :cond_0
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$1200(Lde/telekom/epub/ui/views/TxtView;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    .line 278
    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$1500(Lde/telekom/epub/ui/views/TxtView;)I

    move-result v0

    if-ltz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$1500(Lde/telekom/epub/ui/views/TxtView;)I

    move-result v0

    iget-object v1, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/TxtView;->getPageCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-gt v0, v1, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$700(Lde/telekom/epub/ui/views/TxtView;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$700(Lde/telekom/epub/ui/views/TxtView;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 279
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v0}, Lde/telekom/epub/ui/views/TxtView;->access$700(Lde/telekom/epub/ui/views/TxtView;)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-static {v2}, Lde/telekom/epub/ui/views/TxtView;->access$1500(Lde/telekom/epub/ui/views/TxtView;)I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lde/telekom/epub/ui/views/TxtView;->access$1202(Lde/telekom/epub/ui/views/TxtView;I)I

    .line 283
    :cond_1
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getPaddingLeft()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->paddingLeft:I

    .line 284
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getPaddingRight()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->paddingRight:I

    .line 285
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getPaddingTop()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->paddingTop:I

    .line 286
    iget-object v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->this$0:Lde/telekom/epub/ui/views/TxtView;

    invoke-virtual {v0}, Lde/telekom/epub/ui/views/TxtView;->getPaddingBottom()I

    move-result v0

    iput v0, p0, Lde/telekom/epub/ui/views/TxtView$1;->paddingBottom:I

    return-void
.end method
