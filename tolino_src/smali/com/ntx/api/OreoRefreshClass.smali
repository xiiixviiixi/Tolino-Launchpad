.class public Lcom/ntx/api/OreoRefreshClass;
.super Ljava/lang/Object;
.source "OreoRefreshClass.java"


# static fields
.field public static final DEFAULT_DROP_TIME:J = 0x0L

.field public static final EINK_A2_MODE:I = 0x10

.field public static final EINK_AUTO_MODE:I = 0x8000

.field public static final EINK_AUTO_MODE_REGIONAL:I = 0x0

.field public static final EINK_DITHERING_NTX_Y1:I = 0x8800000

.field public static final EINK_DITHERING_SIMPLE:I = 0x4800000

.field public static final EINK_DITHERING_Y1:I = 0x1800000

.field public static final EINK_DITHERING_Y4:I = 0x2800000

.field public static final EINK_DITHER_MODE_DITHER:I = 0x100

.field public static final EINK_DITHER_MODE_NODITHER:I = 0x0

.field public static final EINK_DU_MODE:I = 0x2

.field public static final EINK_GAMMA_CORRECT:I = 0x200000

.field public static final EINK_GC16_MODE:I = 0x4

.field public static final EINK_GC4_MODE:I = 0x8

.field public static final EINK_GL16_MODE:I = 0x20

.field public static final EINK_GLD16_MODE:I = 0x80

.field public static final EINK_GLOBAL_CHANGE_PERMISSION:Ljava/lang/String; = "ntx.eink_control.CHANGE_PERMISSION"

.field public static final EINK_GLOBAL_DROPFRAMES:Ljava/lang/String; = "ntx.eink_control.DropFrames"

.field public static final EINK_GLOBAL_QUICK_REFRESH:Ljava/lang/String; = "ntx.eink_control.QUICK_REFRESH"

.field public static final EINK_GLOBAL_REFRESH:Ljava/lang/String; = "ntx.eink_control.GLOBAL_REFRESH"

.field public static final EINK_GLR16_MODE:I = 0x40

.field public static final EINK_GU16_MODE:I = 0x84

.field public static final EINK_INIT_MODE:I = 0x1

.field public static final EINK_MONOCHROME:I = 0x400000

.field public static final EINK_MONOCHROME_MODE_NOMONOCHROME:I = 0x0

.field public static final EINK_NO_MERGE:I = -0x80000000

.field public static final EINK_RECT_MODE:I = 0x400

.field public static final EINK_RESET_MODE:I = 0x0

.field public static final EINK_RUBBER_MODE:I = 0x88

.field public static final EINK_STATIC_MODE_CLEAR:I = 0x20000000

.field public static final EINK_STATIC_MODE_SET:I = 0x10000000

.field public static final EINK_UPDATE_MODE_FULL:I = 0x20

.field public static final EINK_UPDATE_MODE_PARTIAL:I = 0x0

.field public static final EINK_WAIT_MODE_NOWAIT:I = 0x0

.field public static final EINK_WAIT_MODE_WAIT:I = 0x40

.field public static final HWC_EINK_DISABLE:I = -0x1

.field public static final HWC_EINK_HANDWRITTEN:I = 0x40000

.field public static final HWC_EINK_HANDWRITTEN_BG:I = 0x100000

.field public static final HWC_EINK_MASK:I = 0x701f0000

.field public static final HWC_EINK_RELATIVE_COORDINATES:I = 0x80000

.field public static final HWC_EINK_SURFACEVIEW:I = 0x10000

.field public static final HWC_EINK_UPDATE_INFO_MASK:I = 0xffff

.field public static final UPDATE_A2_WAIT_MONOCHROME:I = 0x400050

.field public static final UPDATE_MODE_A2_RECT:I = 0x410

.field public static final UPDATE_MODE_APPNDRAWSTROKESYNC:I = 0x1000000

.field public static final UPDATE_MODE_DU_DITHER_Y1:I = 0x1800002

.field public static final UPDATE_MODE_DU_MONO:I = 0x400002

.field public static final UPDATE_MODE_DU_RECT:I = 0x402

.field public static final UPDATE_MODE_DU_RECT_DITHER_Y1:I = 0x1800402

.field public static final UPDATE_MODE_FAST:I = 0x400010

.field public static final UPDATE_MODE_FAST_IMAGE:I = 0x1800010

.field public static final UPDATE_MODE_FULL_A2:I = 0x400030

.field public static final UPDATE_MODE_FULL_DU:I = 0x400022

.field public static final UPDATE_MODE_FULL_DU_WITH_DITHER:I = 0x122

.field public static final UPDATE_MODE_FULL_GC16:I = 0x4

.field public static final UPDATE_MODE_FULL_GLR16:I = 0x60

.field public static final UPDATE_MODE_GC16_AW:I = 0x4

.field public static final UPDATE_MODE_GC16_FULL_WAIT:I = 0x64

.field public static final UPDATE_MODE_GC16_PARTIAL_WAIT:I = 0x44

.field public static final UPDATE_MODE_GC4_WAIT_MONO:I = 0x400048

.field public static final UPDATE_MODE_GLOBAL_FULL_AUTO:I = 0x10008020

.field public static final UPDATE_MODE_GLOBAL_PARTIAL_A2_WITH_DITHER:I = 0x10000110

.field public static final UPDATE_MODE_GLOBAL_PARTIAL_A2_WITH_DITHER_WITH_WAIT:I = 0x10000150

.field public static final UPDATE_MODE_GLOBAL_PARTIAL_DU_WITH_DITHER_WITH_WAIT:I = 0x10000142

.field public static final UPDATE_MODE_GLOBAL_RESET:I = 0x0

.field public static final UPDATE_MODE_PARTIAL_A2:I = 0x10

.field public static final UPDATE_MODE_PARTIAL_A2_WAIT:I = 0x50

.field public static final UPDATE_MODE_PARTIAL_A2_WITH_DITHER:I = 0x110

.field public static final UPDATE_MODE_PARTIAL_A2_WITH_MONO:I = 0x400110

.field public static final UPDATE_MODE_PARTIAL_AUTO:I = 0x8000

.field public static final UPDATE_MODE_PARTIAL_DU:I = 0x2

.field public static final UPDATE_MODE_PARTIAL_DU_WAIT:I = 0x42

.field public static final UPDATE_MODE_PARTIAL_DU_WITH_DITHER:I = 0x102

.field public static final UPDATE_MODE_PARTIAL_DU_WITH_MONO:I = 0x400102

.field public static final UPDATE_MODE_PARTIAL_GC16:I = 0x4

.field public static final UPDATE_MODE_PARTIAL_GC4:I = 0x8

.field public static final UPDATE_MODE_PARTIAL_GC4_WITH_DITHER:I = 0x108

.field public static final UPDATE_MODE_PARTIAL_GC4_WITH_MONO:I = 0x400108

.field public static final UPDATE_MODE_PARTIAL_GL16:I = 0x20

.field public static final UPDATE_MODE_PARTIAL_GLR16:I = 0x40

.field public static final UPDATE_MODE_PEN_UP:I = 0x1000004

.field public static UPDATE_MODE_SCREEN:I = 0x4

.field public static final UPDATE_MODE_SCREEN_2:I = 0x4


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static broadcastChangeEinkControlPermission(Landroid/content/Context;Z)V
    .locals 2

    .line 269
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ntx.eink_control.CHANGE_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "isPermissionNtxApp"

    .line 270
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 272
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 274
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static broadcastDropFramesMode(Landroid/content/Context;JZ)V
    .locals 2

    .line 253
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ntx.eink_control.DropFrames"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "period"

    .line 254
    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string p1, "commandFromNtxApp"

    .line 255
    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 257
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 259
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static broadcastEinkMode(Landroid/content/Context;Ljava/lang/String;IZ)V
    .locals 1

    .line 236
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string/jumbo p1, "updatemode"

    .line 237
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "commandFromNtxApp"

    .line 238
    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 240
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 242
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static changeToFastMode(Landroid/content/Context;)V
    .locals 3

    const-string v0, "ntx.eink_control.GLOBAL_REFRESH"

    const/16 v1, 0x410

    const/4 v2, 0x1

    .line 282
    invoke-static {p0, v0, v1, v2}, Lcom/ntx/api/OreoRefreshClass;->broadcastEinkMode(Landroid/content/Context;Ljava/lang/String;IZ)V

    const/4 v2, 0x0

    .line 284
    invoke-static {p0, v0, v1, v2}, Lcom/ntx/api/OreoRefreshClass;->broadcastEinkMode(Landroid/content/Context;Ljava/lang/String;IZ)V

    return-void
.end method

.method public static disableMandatoryMode()V
    .locals 4

    .line 307
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "ntx.eink_control.GLOBAL_REFRESH"

    const v2, 0x8000

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/ntx/api/OreoRefreshClass;->broadcastEinkMode(Landroid/content/Context;Ljava/lang/String;IZ)V

    .line 308
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/ntx/api/OreoRefreshClass;->broadcastEinkMode(Landroid/content/Context;Ljava/lang/String;IZ)V

    return-void
.end method

.method public static enableMandatoryMode(I)V
    .locals 3

    .line 302
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "ntx.eink_control.GLOBAL_REFRESH"

    const/4 v2, 0x1

    invoke-static {v0, v1, p0, v2}, Lcom/ntx/api/OreoRefreshClass;->broadcastEinkMode(Landroid/content/Context;Ljava/lang/String;IZ)V

    .line 303
    invoke-static {}, Lde/telekom/epub/application/Globals;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v1, p0, v2}, Lcom/ntx/api/OreoRefreshClass;->broadcastEinkMode(Landroid/content/Context;Ljava/lang/String;IZ)V

    return-void
.end method

.method public static fullRefresh(Landroid/content/Context;Z)V
    .locals 3

    .line 297
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AOSP 8 -> fullRefresh(allowMerge="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_0

    :cond_0
    const p1, -0x7ffffffc

    :goto_0
    const-string v0, "ntx.eink_control.QUICK_REFRESH"

    .line 298
    invoke-static {p0, v0, p1, v1}, Lcom/ntx/api/OreoRefreshClass;->broadcastEinkMode(Landroid/content/Context;Ljava/lang/String;IZ)V

    return-void
.end method

.method public static resetEinkMode(Landroid/content/Context;)V
    .locals 3

    const-string v0, "ntx.eink_control.GLOBAL_REFRESH"

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 289
    invoke-static {p0, v0, v1, v2}, Lcom/ntx/api/OreoRefreshClass;->broadcastEinkMode(Landroid/content/Context;Ljava/lang/String;IZ)V

    .line 291
    invoke-static {p0, v0, v1, v1}, Lcom/ntx/api/OreoRefreshClass;->broadcastEinkMode(Landroid/content/Context;Ljava/lang/String;IZ)V

    return-void
.end method
