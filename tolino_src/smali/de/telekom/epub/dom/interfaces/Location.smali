.class public interface abstract Lde/telekom/epub/dom/interfaces/Location;
.super Ljava/lang/Object;
.source "Location.java"


# static fields
.field public static final COMPARE_COMES_FIRST:I = -0x1

.field public static final COMPARE_COMES_FIRST_APPROX:I = -0x2

.field public static final COMPARE_COMES_SECOND:I = 0x2

.field public static final COMPARE_COMES_SECOND_APPROX:I = 0x3

.field public static final COMPARE_EQUAL:I = 0x0

.field public static final COMPARE_SIMILIAR:I = 0x1

.field public static final COMPARE_UNKNOWN:I = 0x4


# virtual methods
.method public abstract compare(Lde/telekom/epub/dom/interfaces/Location;)I
.end method

.method public abstract getPagePosition()D
.end method

.method public abstract release()V
.end method

.method public abstract selectWord(ILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I
.end method

.method public abstract selectWordWithoutImage(ILde/telekom/epub/dom/rmsdk/RMSelectionInfo;Z)I
.end method

.method public abstract toStringVerbose()Ljava/lang/String;
.end method
