.class Lde/telekom/epub/reader/menu/CustomStatusBar$1;
.super Ljava/lang/Object;
.source "CustomStatusBar.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/menu/CustomStatusBar;->initTouch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/CustomStatusBar;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/menu/CustomStatusBar;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lde/telekom/epub/reader/menu/CustomStatusBar$1;->this$0:Lde/telekom/epub/reader/menu/CustomStatusBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 41
    iget-object p1, p0, Lde/telekom/epub/reader/menu/CustomStatusBar$1;->this$0:Lde/telekom/epub/reader/menu/CustomStatusBar;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/CustomStatusBar;->access$000(Lde/telekom/epub/reader/menu/CustomStatusBar;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lde/telekom/epub/ui/lightSettings/LightSettingsController;->toggleLightState(Landroid/content/Context;)Z

    move-result v0

    invoke-static {p1, v0}, Lde/telekom/epub/reader/menu/CustomStatusBar;->access$100(Lde/telekom/epub/reader/menu/CustomStatusBar;Z)V

    return-void
.end method
