.class Lde/telekom/epub/ui/views/TelekomButton$1;
.super Ljava/lang/Object;
.source "TelekomButton.java"

# interfaces
.implements Lde/telekom/epub/utils/FontCache$FontCacheListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/ui/views/TelekomButton;->setTelekomTypeface(Lde/telekom/epub/ui/utils/TelekomTypeface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/ui/views/TelekomButton;


# direct methods
.method constructor <init>(Lde/telekom/epub/ui/views/TelekomButton;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lde/telekom/epub/ui/views/TelekomButton$1;->this$0:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFontLoaded(Landroid/graphics/Typeface;)V
    .locals 1

    .line 118
    iget-object v0, p0, Lde/telekom/epub/ui/views/TelekomButton$1;->this$0:Lde/telekom/epub/ui/views/TelekomButton;

    invoke-virtual {v0, p1}, Lde/telekom/epub/ui/views/TelekomButton;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public onFontLoadingFailed(Ljava/lang/Throwable;)V
    .locals 2

    const-string v0, "TelekomButton"

    const-string v1, "Font bariol-regular.ttf can not be loaded"

    .line 123
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method
