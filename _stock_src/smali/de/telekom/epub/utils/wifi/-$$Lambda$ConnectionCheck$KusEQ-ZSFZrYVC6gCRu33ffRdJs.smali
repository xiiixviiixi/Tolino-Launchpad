.class public final synthetic Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$KusEQ-ZSFZrYVC6gCRu33ffRdJs;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/Throwable;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$KusEQ-ZSFZrYVC6gCRu33ffRdJs;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$KusEQ-ZSFZrYVC6gCRu33ffRdJs;->f$1:Ljava/lang/Throwable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$KusEQ-ZSFZrYVC6gCRu33ffRdJs;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lde/telekom/epub/utils/wifi/-$$Lambda$ConnectionCheck$KusEQ-ZSFZrYVC6gCRu33ffRdJs;->f$1:Ljava/lang/Throwable;

    invoke-static {v0, v1}, Lde/telekom/epub/utils/wifi/ConnectionCheck;->lambda$showNoConnectionDialogThrow$9(Landroid/app/Activity;Ljava/lang/Throwable;)V

    return-void
.end method
