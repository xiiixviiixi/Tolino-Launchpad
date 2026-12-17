.class Lde/telekom/epub/ui/dialog/DialogFactory$CollectionOverviewDeleteInfoDialogCheckboxListener;
.super Ljava/lang/Object;
.source "DialogFactory.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/dialog/DialogFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CollectionOverviewDeleteInfoDialogCheckboxListener"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/dialog/DialogFactory$1;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Lde/telekom/epub/ui/dialog/DialogFactory$CollectionOverviewDeleteInfoDialogCheckboxListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 93
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Lde/telekom/epub/application/ApplicationPreferencesManager;->setPrefCollectionDeleteInfo(Z)V

    return-void
.end method
