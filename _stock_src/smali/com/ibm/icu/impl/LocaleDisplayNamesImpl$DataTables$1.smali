.class final Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables$1;
.super Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables;
.source "LocaleDisplayNamesImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables;->load(Ljava/lang/String;)Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$NO_OP:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;


# direct methods
.method constructor <init>(Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;)V
    .locals 0

    .line 261
    iput-object p1, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables$1;->val$NO_OP:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    invoke-direct {p0}, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables;-><init>()V

    return-void
.end method


# virtual methods
.method public get(Lcom/ibm/icu/util/ULocale;)Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;
    .locals 0

    .line 263
    iget-object p1, p0, Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTables$1;->val$NO_OP:Lcom/ibm/icu/impl/LocaleDisplayNamesImpl$DataTable;

    return-object p1
.end method
