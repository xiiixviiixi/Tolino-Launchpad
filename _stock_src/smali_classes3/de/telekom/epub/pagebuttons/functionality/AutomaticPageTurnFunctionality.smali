.class public Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;
.super Ljava/lang/Object;
.source "AutomaticPageTurnFunctionality.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/functionality/PageButtonHotKeyFunction;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;,
        Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;
    }
.end annotation


# static fields
.field private static final TIME_BEFORE_AUTOMATIC_PAGETURN:J


# instance fields
.field private context:Landroid/content/Context;

.field private final listener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 33
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefAutoPagingInterval()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v0, v0

    sput-wide v0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;->TIME_BEFORE_AUTOMATIC_PAGETURN:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;->context:Landroid/content/Context;

    .line 45
    iput-object p2, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;->listener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    return-void
.end method

.method static synthetic access$000()J
    .locals 2

    .line 31
    sget-wide v0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;->TIME_BEFORE_AUTOMATIC_PAGETURN:J

    return-wide v0
.end method

.method private disableAutoPaging()V
    .locals 3

    .line 78
    invoke-static {}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->getInstance()Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->setAutoPagingActive(ZLde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 79
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;->context:Landroid/content/Context;

    const-string v2, "AutoPaging disabled !"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private enableAutoPaging()V
    .locals 3

    .line 86
    invoke-static {}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->getInstance()Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;

    move-result-object v0

    iget-object v1, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;->listener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->setAutoPagingActive(ZLde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    .line 87
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;->context:Landroid/content/Context;

    const-string v1, "AutoPaging enabled !"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static getAutomaticPageTurnCalibrationDialog(Landroid/content/Context;)Landroid/app/Dialog;
    .locals 1

    .line 98
    new-instance v0, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;

    invoke-direct {v0, p0}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$ConfigureAutoPagingDialog;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 1

    const/16 v0, 0xa

    return v0
.end method

.method public isAutoPagingEnabled()Z
    .locals 1

    .line 71
    invoke-static {}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->getInstance()Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality$AutomaticPagingManager;->getAutoPagingEnabled()Z

    move-result v0

    return v0
.end method

.method public run()V
    .locals 1

    .line 58
    invoke-virtual {p0}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;->isAutoPagingEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 59
    invoke-direct {p0}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;->disableAutoPaging()V

    goto :goto_0

    .line 61
    :cond_0
    invoke-direct {p0}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;->enableAutoPaging()V

    :goto_0
    return-void
.end method
