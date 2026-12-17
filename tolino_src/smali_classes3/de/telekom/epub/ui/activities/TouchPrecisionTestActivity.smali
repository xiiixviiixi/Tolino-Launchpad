.class public Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;
.super Landroid/app/Activity;
.source "TouchPrecisionTestActivity.java"

# interfaces
.implements Lde/telekom/epub/ui/views/DrawingView$TouchListFullListener;


# instance fields
.field private circlePointsFromFile:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;"
        }
    .end annotation
.end field

.field private dateFormat:Ljava/text/DateFormat;

.field private drawingView:Lde/telekom/epub/ui/views/DrawingView;

.field private outStream:Ljava/io/FileOutputStream;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->circlePointsFromFile:Ljava/util/List;

    .line 30
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "dd/MM/yyyy HH:mm:ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->dateFormat:Ljava/text/DateFormat;

    return-void
.end method

.method private getTouchPointsFromFile()V
    .locals 5

    .line 96
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->isExternalStorageReadable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 97
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "touch_points.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 102
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 103
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v2, ":"

    .line 104
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 107
    array-length v2, v0

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    const/4 v2, 0x0

    .line 108
    aget-object v2, v0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    .line 109
    aget-object v0, v0, v3

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 110
    iget-object v3, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->circlePointsFromFile:Ljava/util/List;

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v2, v0}, Landroid/graphics/Point;-><init>(II)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 113
    :cond_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 115
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 117
    :goto_1
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->circlePointsFromFile:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_2

    .line 118
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->drawingView:Lde/telekom/epub/ui/views/DrawingView;

    iget-object v1, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->circlePointsFromFile:Ljava/util/List;

    invoke-virtual {v0, v1}, Lde/telekom/epub/ui/views/DrawingView;->setCirclePoints(Ljava/util/List;)V

    :cond_2
    return-void
.end method

.method private saveTouchPoints(Z)V
    .locals 10

    const-string v0, ";"

    .line 127
    iget-object v1, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->outStream:Ljava/io/FileOutputStream;

    if-eqz v1, :cond_1

    .line 129
    iget-object v1, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->drawingView:Lde/telekom/epub/ui/views/DrawingView;

    invoke-virtual {v1}, Lde/telekom/epub/ui/views/DrawingView;->getTouchPointsList()Ljava/util/List;

    move-result-object v1

    .line 130
    iget-object v2, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->drawingView:Lde/telekom/epub/ui/views/DrawingView;

    invoke-virtual {v2}, Lde/telekom/epub/ui/views/DrawingView;->getCirclePoints()Ljava/util/List;

    move-result-object v2

    if-eqz p1, :cond_0

    .line 132
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p1

    goto :goto_0

    .line 134
    :cond_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    :goto_0
    const/4 v3, 0x0

    :goto_1
    if-ge v3, p1, :cond_1

    .line 139
    :try_start_0
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->getIndex()I

    move-result v4

    .line 140
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;

    invoke-virtual {v6}, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->getTouchPoint()Landroid/graphics/Point;

    move-result-object v6

    iget v6, v6, Landroid/graphics/Point;->x:I

    sub-int/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    .line 141
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Point;

    iget v6, v6, Landroid/graphics/Point;->y:I

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;

    invoke-virtual {v7}, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->getTouchPoint()Landroid/graphics/Point;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Point;->y:I

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    .line 142
    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    .line 144
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->dateFormat:Ljava/text/DateFormat;

    invoke-virtual {v9, v7}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Point;

    iget v7, v7, Landroid/graphics/Point;->x:I

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->getTouchPoint()Landroid/graphics/Point;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Point;->x:I

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;

    invoke-virtual {v4}, Lde/telekom/epub/ui/views/DrawingView$IntegerPointTuple;->getTouchPoint()Landroid/graphics/Point;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Point;->y:I

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 146
    iget-object v5, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->outStream:Ljava/io/FileOutputStream;

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_1

    :catch_0
    move-exception p1

    .line 151
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    :catch_1
    move-exception p1

    .line 149
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :cond_1
    :goto_2
    return-void
.end method


# virtual methods
.method public isExternalStorageReadable()Z
    .locals 2

    .line 83
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    .line 84
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "mounted_ro"

    .line 85
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public isExternalStorageWritable()Z
    .locals 2

    .line 74
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v0

    const-string v1, "mounted"

    .line 75
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public listIsFull()V
    .locals 1

    const/4 v0, 0x0

    .line 159
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->saveTouchPoints(Z)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 36
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0140

    .line 37
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->setContentView(I)V

    const p1, 0x7f080616

    .line 39
    invoke-virtual {p0, p1}, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lde/telekom/epub/ui/views/DrawingView;

    iput-object p1, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->drawingView:Lde/telekom/epub/ui/views/DrawingView;

    .line 41
    invoke-virtual {p0}, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->isExternalStorageWritable()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 42
    new-instance p1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, "touch_precision_log.txt"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    iput-object v0, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->outStream:Ljava/io/FileOutputStream;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 46
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 50
    :cond_0
    :goto_0
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->getTouchPointsFromFile()V

    .line 51
    iget-object p1, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->drawingView:Lde/telekom/epub/ui/views/DrawingView;

    invoke-virtual {p1, p0}, Lde/telekom/epub/ui/views/DrawingView;->setTouchListFullListener(Lde/telekom/epub/ui/views/DrawingView$TouchListFullListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 68
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .locals 1

    .line 56
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    const/4 v0, 0x1

    .line 57
    invoke-direct {p0, v0}, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->saveTouchPoints(Z)V

    .line 60
    :try_start_0
    iget-object v0, p0, Lde/telekom/epub/ui/activities/TouchPrecisionTestActivity;->outStream:Ljava/io/FileOutputStream;

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 62
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method
