.class public final synthetic Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$wjR58qw-7FAdJr0kJYrTIucteCI;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lio/reactivex/rxjava3/functions/Function;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$wjR58qw-7FAdJr0kJYrTIucteCI;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$wjR58qw-7FAdJr0kJYrTIucteCI;

    invoke-direct {v0}, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$wjR58qw-7FAdJr0kJYrTIucteCI;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$wjR58qw-7FAdJr0kJYrTIucteCI;->INSTANCE:Lde/telekom/epub/ui/dialog/-$$Lambda$TransferDialog$wjR58qw-7FAdJr0kJYrTIucteCI;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lokhttp3/ResponseBody;

    invoke-static {p1}, Lde/telekom/epub/ui/dialog/TransferDialog;->lambda$wjR58qw-7FAdJr0kJYrTIucteCI(Lokhttp3/ResponseBody;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
