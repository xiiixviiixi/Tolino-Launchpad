.class public final Lcom/shamanland/fonticon/R$styleable;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/shamanland/fonticon/R;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "styleable"
.end annotation


# static fields
.field public static final CompoundDrawables:[I

.field public static final CompoundDrawables_iconBottom:I = 0x0

.field public static final CompoundDrawables_iconEnd:I = 0x1

.field public static final CompoundDrawables_iconLeft:I = 0x2

.field public static final CompoundDrawables_iconRight:I = 0x3

.field public static final CompoundDrawables_iconStart:I = 0x4

.field public static final CompoundDrawables_iconTop:I = 0x5

.field public static final FontIconDrawable:[I

.field public static final FontIconDrawable_autoMirrored:I = 0x0

.field public static final FontIconDrawable_drawableFontNumber:I = 0x1

.field public static final FontIconDrawable_needMirroring:I = 0x2

.field public static final FontIconDrawable_text:I = 0x3

.field public static final FontIconDrawable_textColor:I = 0x4

.field public static final FontIconDrawable_textSize:I = 0x5

.field public static final FontIconView:[I

.field public static final FontIconView_overridePressed:I = 0x0

.field public static final FontIconView_pressedGlowColor:I = 0x1

.field public static final FontIconView_pressedGlowRadius:I = 0x2

.field public static final FontIconView_viewFontNumber:I = 0x3


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x6

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/shamanland/fonticon/R$styleable;->CompoundDrawables:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/shamanland/fonticon/R$styleable;->FontIconDrawable:[I

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lcom/shamanland/fonticon/R$styleable;->FontIconView:[I

    return-void

    :array_0
    .array-data 4
        0x7f0300d9
        0x7f0300da
        0x7f0300db
        0x7f0300dc
        0x7f0300dd
        0x7f0300e0
    .end array-data

    :array_1
    .array-data 4
        0x7f030030
        0x7f0300ac
        0x7f03013e
        0x7f030193
        0x7f03019d
        0x7f0301a1
    .end array-data

    :array_2
    .array-data 4
        0x7f030144
        0x7f030150
        0x7f030151
        0x7f0301bf
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
