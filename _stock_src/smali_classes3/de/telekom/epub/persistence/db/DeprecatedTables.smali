.class public Lde/telekom/epub/persistence/db/DeprecatedTables;
.super Ljava/lang/Object;
.source "DeprecatedTables.java"


# static fields
.field public static final TABLE_NAME_AUTHORS:Ljava/lang/String; = "authors"

.field public static final TABLE_NAME_AUTHORS_COLUMN_FIRST_NAME:Ljava/lang/String; = "firstname"

.field public static final TABLE_NAME_AUTHORS_COLUMN_LAST_NAME:Ljava/lang/String; = "lastname"

.field public static final TABLE_NAME_AUTHORS_COLUMN_NAME:Ljava/lang/String; = "name"

.field public static final TABLE_NAME_AUTHORS_COLUMN_PRIMARY_KEY:Ljava/lang/String; = "_id"

.field public static final TABLE_NAME_COMMENTS:Ljava/lang/String; = "comments"

.field public static final TABLE_NAME_COMMENTS_COLUMN_DELIVERABLE_ID:Ljava/lang/String; = "deliverableId"

.field public static final TABLE_NAME_COMMENTS_COLUMN_DELIVERABLE_UUID:Ljava/lang/String; = "uuid"

.field public static final TABLE_NAME_COMMENTS_COLUMN_END_POSITION:Ljava/lang/String; = "endPosition"

.field public static final TABLE_NAME_COMMENTS_COLUMN_FKEY_DELIVERABLE:Ljava/lang/String; = "fkeyDeliverable"

.field public static final TABLE_NAME_COMMENTS_COLUMN_LASTEDITED:Ljava/lang/String; = "lastEdited"

.field public static final TABLE_NAME_COMMENTS_COLUMN_MARKED_BOOK_TEXT:Ljava/lang/String; = "markedBookText"

.field public static final TABLE_NAME_COMMENTS_COLUMN_MARKER_COMMENT:Ljava/lang/String; = "markerComment"

.field public static final TABLE_NAME_COMMENTS_COLUMN_PRIMARY_KEY:Ljava/lang/String; = "_id"

.field public static final TABLE_NAME_COMMENTS_COLUMN_START_POSITION:Ljava/lang/String; = "rmsdkPosition"

.field public static final TABLE_NAME_DOGEARS:Ljava/lang/String; = "dogears"

.field public static final TABLE_NAME_DOGEARS_COLUMN_FKEY_DELIVERABLE:Ljava/lang/String; = "fkeyDeliverable"

.field public static final TABLE_NAME_DOGEARS_COLUMN_NAME:Ljava/lang/String; = "name"

.field public static final TABLE_NAME_DOGEARS_COLUMN_POSITION:Ljava/lang/String; = "position"

.field public static final TABLE_NAME_DOGEARS_COLUMN_PRIMARY_KEY:Ljava/lang/String; = "_id"

.field public static final TABLE_NAME_DOGEARS_DELIVERABLE_ID:Ljava/lang/String; = "deliverableId"

.field public static final TABLE_NAME_DOGEARS_DELIVERABLE_UUID:Ljava/lang/String; = "uuid"

.field public static final TABLE_NAME_REQUEST_STATUS:Ljava/lang/String; = "requestStatus"

.field public static final TABLE_NAME_THUMBNAILS:Ljava/lang/String; = "thumbsnails"

.field public static final TABLE_NAME_USER_TRACKING:Ljava/lang/String; = "userTracking"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
