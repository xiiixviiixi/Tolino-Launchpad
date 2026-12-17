.class public Lde/telekom/epub/persistence/provider/BusinessCallCursor;
.super Landroid/database/CursorWrapper;
.source "BusinessCallCursor.java"


# instance fields
.field private serviceCommandId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/database/Cursor;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Landroid/database/CursorWrapper;-><init>(Landroid/database/Cursor;)V

    const/4 p1, 0x0

    .line 24
    iput-object p1, p0, Lde/telekom/epub/persistence/provider/BusinessCallCursor;->serviceCommandId:Ljava/lang/String;

    .line 36
    iput-object p2, p0, Lde/telekom/epub/persistence/provider/BusinessCallCursor;->serviceCommandId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getServiceCommandId()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lde/telekom/epub/persistence/provider/BusinessCallCursor;->serviceCommandId:Ljava/lang/String;

    return-object v0
.end method

.method public hasServiceCommandId()Z
    .locals 1

    .line 52
    iget-object v0, p0, Lde/telekom/epub/persistence/provider/BusinessCallCursor;->serviceCommandId:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
