.class public final synthetic Lde/telekom/epub/ui/views/-$$Lambda$TolinoWebView$ry-GsEj7vnZAXWxv2XCX05shl0E;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# static fields
.field public static final synthetic INSTANCE:Lde/telekom/epub/ui/views/-$$Lambda$TolinoWebView$ry-GsEj7vnZAXWxv2XCX05shl0E;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 1

    new-instance v0, Lde/telekom/epub/ui/views/-$$Lambda$TolinoWebView$ry-GsEj7vnZAXWxv2XCX05shl0E;

    invoke-direct {v0}, Lde/telekom/epub/ui/views/-$$Lambda$TolinoWebView$ry-GsEj7vnZAXWxv2XCX05shl0E;-><init>()V

    sput-object v0, Lde/telekom/epub/ui/views/-$$Lambda$TolinoWebView$ry-GsEj7vnZAXWxv2XCX05shl0E;->INSTANCE:Lde/telekom/epub/ui/views/-$$Lambda$TolinoWebView$ry-GsEj7vnZAXWxv2XCX05shl0E;

    return-void
.end method

.method private synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 0

    invoke-static {p1}, Lde/telekom/epub/ui/views/TolinoWebView;->lambda$disableMarkText$0(Landroid/view/View;)Z

    move-result p1

    return p1
.end method
