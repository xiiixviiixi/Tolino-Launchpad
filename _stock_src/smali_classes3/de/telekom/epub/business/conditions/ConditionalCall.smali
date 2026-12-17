.class public abstract Lde/telekom/epub/business/conditions/ConditionalCall;
.super Ljava/lang/Object;
.source "ConditionalCall.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lde/telekom/epub/business/conditions/ConditionalCall$PositiveOnClickListener;,
        Lde/telekom/epub/business/conditions/ConditionalCall$ConditionalCallListener;
    }
.end annotation


# instance fields
.field protected context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-object p1, p0, Lde/telekom/epub/business/conditions/ConditionalCall;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public abstract check(Lde/telekom/epub/business/conditions/ConditionalCall$ConditionalCallListener;)V
.end method
