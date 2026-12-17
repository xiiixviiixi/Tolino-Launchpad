.class public Lde/telekom/epub/pagebuttons/functionality/ToggleTouchFunctionaity;
.super Ljava/lang/Object;
.source "ToggleTouchFunctionaity.java"

# interfaces
.implements Lde/telekom/epub/pagebuttons/functionality/PageButtonHotKeyFunction;


# static fields
.field public static final TOGGLE_TOUCH_REQUESTED:Ljava/lang/String; = "TOGGLE_TOUCH_REQUESTED"


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lde/telekom/epub/pagebuttons/functionality/ToggleTouchFunctionaity;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getId()I
    .locals 1

    const/16 v0, 0xb

    return v0
.end method

.method public run()V
    .locals 3

    .line 24
    iget-object v0, p0, Lde/telekom/epub/pagebuttons/functionality/ToggleTouchFunctionaity;->context:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "TOGGLE_TOUCH_REQUESTED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
