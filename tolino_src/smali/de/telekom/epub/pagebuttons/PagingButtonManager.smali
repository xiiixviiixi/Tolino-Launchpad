.class public Lde/telekom/epub/pagebuttons/PagingButtonManager;
.super Ljava/lang/Object;
.source "PagingButtonManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;
    }
.end annotation


# static fields
.field public static final AUTOMATIC_PAGING:I = 0xa

.field public static final BRIGHTER:I = 0x5

.field public static final BROWSER:I = 0x4

.field public static final COLDER:I = 0x7

.field public static final DARKER:I = 0x6

.field public static final DISABLE_TOUCH:I = 0xb

.field public static final HOME_BUTTON:I = 0x0

.field public static final LAST_READ_BOOK:I = 0x2

.field public static final LIGHT_SETTINGS:I = 0x3

.field public static final NO_FUNCTION:I = -0x1

.field public static final SETTINGS:I = 0x1

.field public static final SHUTDOWN:I = 0x9

.field public static final WARMER:I = 0x8

.field private static instance:Lde/telekom/epub/pagebuttons/PagingButtonManager;


# instance fields
.field private firstDownTime:Ljava/lang/Long;

.field private handledKeyCodes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private listener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Integer;

    const/16 v1, 0x16

    .line 58
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/16 v1, 0x13

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/16 v1, 0x15

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const/16 v1, 0x14

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->handledKeyCodes:Ljava/util/List;

    return-void
.end method

.method private getAssignedGesture(Z)I
    .locals 0

    if-eqz p1, :cond_0

    .line 309
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefLowerPagingButtonFunction()I

    move-result p1

    return p1

    .line 311
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object p1

    invoke-virtual {p1}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefUpperPagingButtonFunction()I

    move-result p1

    return p1
.end method

.method private getHotKeyFunction(ILandroid/app/Activity;)Lde/telekom/epub/pagebuttons/functionality/PageButtonHotKeyFunction;
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x16

    if-eq p1, v1, :cond_1

    const/16 v1, 0x13

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    .line 198
    :goto_1
    invoke-direct {p0, p1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getAssignedGesture(Z)I

    move-result p1

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x0

    return-object p1

    .line 234
    :pswitch_0
    new-instance p1, Lde/telekom/epub/pagebuttons/functionality/ToggleTouchFunctionaity;

    invoke-direct {p1, p2}, Lde/telekom/epub/pagebuttons/functionality/ToggleTouchFunctionaity;-><init>(Landroid/content/Context;)V

    return-object p1

    .line 231
    :pswitch_1
    new-instance p1, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;

    iget-object v0, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->listener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    invoke-direct {p1, p2, v0}, Lde/telekom/epub/pagebuttons/functionality/AutomaticPageTurnFunctionality;-><init>(Landroid/content/Context;Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V

    return-object p1

    .line 228
    :pswitch_2
    new-instance p1, Lde/telekom/epub/pagebuttons/functionality/EmulatePowerButtonPressFunctionality;

    invoke-direct {p1, p2}, Lde/telekom/epub/pagebuttons/functionality/EmulatePowerButtonPressFunctionality;-><init>(Landroid/content/Context;)V

    return-object p1

    .line 225
    :pswitch_3
    new-instance p1, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;

    sget-object v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->WARMER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    invoke-direct {p1, p2, v0}, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;-><init>(Landroid/content/Context;Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;)V

    return-object p1

    .line 222
    :pswitch_4
    new-instance p1, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;

    sget-object v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->COLDER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    invoke-direct {p1, p2, v0}, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;-><init>(Landroid/content/Context;Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;)V

    return-object p1

    .line 219
    :pswitch_5
    new-instance p1, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;

    sget-object v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->DARKER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    invoke-direct {p1, p2, v0}, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;-><init>(Landroid/content/Context;Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;)V

    return-object p1

    .line 216
    :pswitch_6
    new-instance p1, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;

    sget-object v0, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;->BRIGHTER:Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;

    invoke-direct {p1, p2, v0}, Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality;-><init>(Landroid/content/Context;Lde/telekom/epub/pagebuttons/functionality/ChangeIluminationFunctionality$Actions;)V

    return-object p1

    .line 213
    :pswitch_7
    new-instance p1, Lde/telekom/epub/pagebuttons/functionality/GoToBrowserFunctionality;

    invoke-direct {p1, p2}, Lde/telekom/epub/pagebuttons/functionality/GoToBrowserFunctionality;-><init>(Landroid/content/Context;)V

    return-object p1

    .line 210
    :pswitch_8
    new-instance p1, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;

    invoke-direct {p1, p2, v0}, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;-><init>(Landroid/content/Context;I)V

    return-object p1

    .line 207
    :pswitch_9
    new-instance p1, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;

    invoke-direct {p1, p2}, Lde/telekom/epub/pagebuttons/functionality/OpenLastReadBook;-><init>(Landroid/content/Context;)V

    return-object p1

    .line 204
    :pswitch_a
    new-instance p1, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;

    invoke-direct {p1, p2}, Lde/telekom/epub/pagebuttons/functionality/OpenSettingsFunctionality;-><init>(Landroid/content/Context;)V

    return-object p1

    .line 201
    :pswitch_b
    new-instance p1, Lde/telekom/epub/pagebuttons/functionality/GoToHomeFunctionality;

    invoke-direct {p1, p2}, Lde/telekom/epub/pagebuttons/functionality/GoToHomeFunctionality;-><init>(Landroid/app/Activity;)V

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getInstance()Lde/telekom/epub/pagebuttons/PagingButtonManager;
    .locals 1

    .line 73
    sget-object v0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->instance:Lde/telekom/epub/pagebuttons/PagingButtonManager;

    if-nez v0, :cond_0

    .line 74
    new-instance v0, Lde/telekom/epub/pagebuttons/PagingButtonManager;

    invoke-direct {v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;-><init>()V

    sput-object v0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->instance:Lde/telekom/epub/pagebuttons/PagingButtonManager;

    .line 76
    :cond_0
    sget-object v0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->instance:Lde/telekom/epub/pagebuttons/PagingButtonManager;

    return-object v0
.end method

.method public static getMotionEvent(ZZ)Landroid/view/MotionEvent;
    .locals 8

    .line 80
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 81
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const/4 v4, 0x1

    xor-int/2addr p0, v4

    if-eqz p1, :cond_0

    .line 83
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenWidthPixels()I

    move-result v4

    .line 84
    :cond_0
    invoke-static {}, Lde/telekom/epub/application/Globals;->getScreenHeightPixels()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    const/4 v7, 0x0

    int-to-float v5, v4

    int-to-float v6, p1

    move v4, p0

    .line 87
    invoke-static/range {v0 .. v7}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p0

    return-object p0
.end method

.method private handleButtonPress(Landroid/view/KeyEvent;Z)Z
    .locals 5

    .line 154
    invoke-static {}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getInstance()Lde/telekom/epub/application/ApplicationPreferencesManager;

    move-result-object v0

    invoke-virtual {v0}, Lde/telekom/epub/application/ApplicationPreferencesManager;->getPrefIsInvertedPageButtonsEnabled()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p2, :cond_1

    .line 155
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    invoke-direct {p0, v1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->hasLongPressGesturesAssigned(Z)Z

    move-result v4

    if-ne v3, v4, :cond_1

    new-array p1, v2, [Ljava/lang/Object;

    const-string p2, "action down on next page button detected"

    .line 156
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 157
    invoke-direct {p0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->hasAViewToDispatchKeyTo()Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz v0, :cond_0

    .line 159
    iget-object p1, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->listener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    invoke-interface {p1}, Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;->onPreviousView()V

    goto :goto_0

    .line 161
    :cond_0
    iget-object p1, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->listener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    invoke-interface {p1}, Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;->onNextView()V

    :goto_0
    return v1

    :cond_1
    if-nez p2, :cond_3

    .line 165
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    invoke-direct {p0, v2}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->hasLongPressGesturesAssigned(Z)Z

    move-result p2

    if-ne p1, p2, :cond_3

    new-array p1, v2, [Ljava/lang/Object;

    const-string p2, "action down on previous page button detected"

    .line 166
    invoke-static {p2, p1}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 167
    invoke-direct {p0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->hasAViewToDispatchKeyTo()Z

    move-result p1

    if-eqz p1, :cond_3

    if-eqz v0, :cond_2

    .line 169
    iget-object p1, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->listener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    invoke-interface {p1}, Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;->onNextView()V

    goto :goto_1

    .line 171
    :cond_2
    iget-object p1, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->listener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    invoke-interface {p1}, Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;->onPreviousView()V

    :goto_1
    return v1

    :cond_3
    return v2
.end method

.method private handleLongPressGesture(Landroid/view/KeyEvent;Landroid/app/Activity;)V
    .locals 1

    .line 139
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-direct {p0, p1, p2}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getHotKeyFunction(ILandroid/app/Activity;)Lde/telekom/epub/pagebuttons/functionality/PageButtonHotKeyFunction;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 141
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Longpress function: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Lde/telekom/epub/pagebuttons/functionality/PageButtonHotKeyFunction;->getId()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " starting!"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "PagingButtonManager"

    invoke-static {v0, p2}, Lde/telekom/epub/application/exception/LogUtils;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    invoke-interface {p1}, Lde/telekom/epub/pagebuttons/functionality/PageButtonHotKeyFunction;->run()V

    :cond_0
    return-void
.end method

.method private hasAViewToDispatchKeyTo()Z
    .locals 1

    .line 283
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->listener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method private hasLongPressGesturesAssigned(Z)Z
    .locals 1

    .line 295
    invoke-direct {p0, p1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->getAssignedGesture(Z)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private isHandledKey(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 269
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->handledKeyCodes:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 270
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    if-ne v2, v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private isLowerButton(I)Z
    .locals 1

    const/16 v0, 0x16

    if-eq p1, v0, :cond_1

    const/16 v0, 0x13

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private longpressDetector(Landroid/view/KeyEvent;)Z
    .locals 7

    .line 247
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->firstDownTime:Ljava/lang/Long;

    if-nez v0, :cond_0

    .line 248
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->firstDownTime:Ljava/lang/Long;

    return v1

    .line 251
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    iget-object v0, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->firstDownTime:Ljava/lang/Long;

    if-eqz v0, :cond_2

    .line 252
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v3

    iget-object p1, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->firstDownTime:Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x258

    cmp-long p1, v3, v5

    if-lez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    const/4 p1, 0x0

    .line 253
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->firstDownTime:Ljava/lang/Long;

    :cond_2
    return v1
.end method


# virtual methods
.method public assignControlledView(Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->listener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    return-void
.end method

.method public getControlledView()Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;
    .locals 1

    .line 107
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/PagingButtonManager;->listener:Lde/telekom/epub/pagebuttons/PagingButtonManager$PageButtonManagerView;

    return-object v0
.end method

.method public getHotKeyFunctionNameById(ILandroid/content/Context;)Ljava/lang/String;
    .locals 0

    packed-switch p1, :pswitch_data_0

    const-string p1, ""

    return-object p1

    :pswitch_0
    const p1, 0x7f0e03d7

    .line 361
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1
    const p1, 0x7f0e03d2

    .line 358
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_2
    const p1, 0x7f0e03dd

    .line 355
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_3
    const p1, 0x7f0e03de

    .line 352
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_4
    const p1, 0x7f0e03d5

    .line 349
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_5
    const p1, 0x7f0e03d6

    .line 346
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_6
    const p1, 0x7f0e03d3

    .line 343
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_7
    const p1, 0x7f0e03d4

    .line 340
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_8
    const p1, 0x7f0e03da

    .line 337
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_9
    const p1, 0x7f0e03d9

    .line 334
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_a
    const p1, 0x7f0e03dc

    .line 331
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_b
    const p1, 0x7f0e03d8

    .line 328
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_c
    const p1, 0x7f0e03db

    .line 325
    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onKeyEvent(Landroid/view/KeyEvent;Landroid/app/Activity;)Z
    .locals 2

    .line 118
    invoke-direct {p0, p1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->isHandledKey(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 122
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-direct {p0, v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->isLowerButton(I)Z

    move-result v0

    .line 123
    invoke-direct {p0, v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->hasLongPressGesturesAssigned(Z)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 124
    invoke-direct {p0, p1}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->longpressDetector(Landroid/view/KeyEvent;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 125
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->handleLongPressGesture(Landroid/view/KeyEvent;Landroid/app/Activity;)V

    const/4 p1, 0x1

    return p1

    .line 130
    :cond_1
    invoke-direct {p0, p1, v0}, Lde/telekom/epub/pagebuttons/PagingButtonManager;->handleButtonPress(Landroid/view/KeyEvent;Z)Z

    move-result p1

    return p1
.end method
