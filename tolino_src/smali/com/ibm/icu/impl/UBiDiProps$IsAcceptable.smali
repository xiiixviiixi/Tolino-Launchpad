.class final Lcom/ibm/icu/impl/UBiDiProps$IsAcceptable;
.super Ljava/lang/Object;
.source "UBiDiProps.java"

# interfaces
.implements Lcom/ibm/icu/impl/ICUBinary$Authenticate;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ibm/icu/impl/UBiDiProps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "IsAcceptable"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ibm/icu/impl/UBiDiProps;


# direct methods
.method private constructor <init>(Lcom/ibm/icu/impl/UBiDiProps;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/ibm/icu/impl/UBiDiProps$IsAcceptable;->this$0:Lcom/ibm/icu/impl/UBiDiProps;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/ibm/icu/impl/UBiDiProps;Lcom/ibm/icu/impl/UBiDiProps$1;)V
    .locals 0

    .line 91
    invoke-direct {p0, p1}, Lcom/ibm/icu/impl/UBiDiProps$IsAcceptable;-><init>(Lcom/ibm/icu/impl/UBiDiProps;)V

    return-void
.end method


# virtual methods
.method public isDataVersionAcceptable([B)Z
    .locals 2

    const/4 v0, 0x0

    .line 93
    aget-byte p1, p1, v0

    const/4 v1, 0x2

    if-ne p1, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method
