.class Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener$1;
.super Ljava/lang/Object;
.source "ReaderMenuView.java"

# interfaces
.implements Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;


# direct methods
.method constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;)V
    .locals 0

    .line 1211
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener$1;->this$1:Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTimeoutChanged(I)V
    .locals 2

    .line 1214
    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener$1;->this$1:Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;

    iget-object v0, v0, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$2000(Lde/telekom/epub/reader/menu/ReaderMenuView;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screen_off_timeout"

    invoke-static {v0, v1, p1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1215
    iget-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener$1;->this$1:Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;

    iget-object p1, p1, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$3400(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    return-void
.end method
