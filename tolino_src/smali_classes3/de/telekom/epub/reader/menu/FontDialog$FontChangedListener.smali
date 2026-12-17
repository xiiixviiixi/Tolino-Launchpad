.class Lde/telekom/epub/reader/menu/FontDialog$FontChangedListener;
.super Ljava/lang/Object;
.source "FontDialog.java"

# interfaces
.implements Lde/telekom/epub/reader/menu/FontDialogListAdapter$IFontItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/reader/menu/FontDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FontChangedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lde/telekom/epub/reader/menu/FontDialog;


# direct methods
.method private constructor <init>(Lde/telekom/epub/reader/menu/FontDialog;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lde/telekom/epub/reader/menu/FontDialog$FontChangedListener;->this$0:Lde/telekom/epub/reader/menu/FontDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/reader/menu/FontDialog;Lde/telekom/epub/reader/menu/FontDialog$1;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lde/telekom/epub/reader/menu/FontDialog$FontChangedListener;-><init>(Lde/telekom/epub/reader/menu/FontDialog;)V

    return-void
.end method


# virtual methods
.method public onFontClicked(Landroid/view/View;I)V
    .locals 0

    .line 53
    iget-object p1, p0, Lde/telekom/epub/reader/menu/FontDialog$FontChangedListener;->this$0:Lde/telekom/epub/reader/menu/FontDialog;

    invoke-static {p1}, Lde/telekom/epub/reader/menu/FontDialog;->access$100(Lde/telekom/epub/reader/menu/FontDialog;)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, p2

    invoke-static {p1}, Lde/telekom/epub/reader/menu/FontSettings;->getFontByDisplayedName(Ljava/lang/String;)Lde/telekom/epub/ui/types/FontType;

    move-result-object p1

    .line 54
    iget-object p2, p0, Lde/telekom/epub/reader/menu/FontDialog$FontChangedListener;->this$0:Lde/telekom/epub/reader/menu/FontDialog;

    invoke-static {p2}, Lde/telekom/epub/reader/menu/FontDialog;->access$200(Lde/telekom/epub/reader/menu/FontDialog;)Lde/telekom/epub/reader/menu/FontDialog$IDialogFontSelected;

    move-result-object p2

    invoke-virtual {p1}, Lde/telekom/epub/ui/types/FontType;->toShortString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lde/telekom/epub/reader/menu/FontDialog$IDialogFontSelected;->onFontSelected(Ljava/lang/String;)V

    .line 55
    iget-object p1, p0, Lde/telekom/epub/reader/menu/FontDialog$FontChangedListener;->this$0:Lde/telekom/epub/reader/menu/FontDialog;

    invoke-virtual {p1}, Lde/telekom/epub/reader/menu/FontDialog;->dismiss()V

    return-void
.end method
