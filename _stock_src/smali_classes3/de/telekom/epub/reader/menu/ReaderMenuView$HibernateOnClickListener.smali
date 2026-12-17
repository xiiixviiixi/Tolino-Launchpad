.class Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;
.super Ljava/lang/Object;
.source "ReaderMenuView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/ReaderMenuView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "HibernateOnClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V
    .locals 0

    .line 1208
    iput-object p1, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/menu/ReaderMenuView;Lde/telekom/epub/reader/menu/ReaderMenuView$1;)V
    .locals 0

    .line 1208
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1211
    new-instance p1, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;

    iget-object v0, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    invoke-virtual {v0}, Lde/telekom/epub/reader/menu/ReaderMenuView;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener$1;

    invoke-direct {v1, p0}, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener$1;-><init>(Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;)V

    iget-object v2, p0, Lde/telekom/epub/reader/menu/ReaderMenuView$HibernateOnClickListener;->this$0:Lde/telekom/epub/reader/menu/ReaderMenuView;

    .line 1217
    invoke-static {v2}, Lde/telekom/epub/reader/menu/ReaderMenuView;->access$3500(Lde/telekom/epub/reader/menu/ReaderMenuView;)I

    move-result v2

    invoke-direct {p1, v0, v1, v2}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;-><init>(Landroid/content/Context;Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog$OnTimeoutChangedListener;I)V

    invoke-virtual {p1}, Lde/telekom/epub/ui/dialog/ScreenTimeoutSettingsDialog;->show()V

    return-void
.end method
