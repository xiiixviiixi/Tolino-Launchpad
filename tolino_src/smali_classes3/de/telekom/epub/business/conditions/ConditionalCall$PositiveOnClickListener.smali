.class public Lde/telekom/epub/business/conditions/ConditionalCall$PositiveOnClickListener;
.super Ljava/lang/Object;
.source "ConditionalCall.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/business/conditions/ConditionalCall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "PositiveOnClickListener"
.end annotation


# instance fields
.field listener:Lde/telekom/epub/business/conditions/ConditionalCall$ConditionalCallListener;

.field final synthetic this$0:Lde/telekom/epub/business/conditions/ConditionalCall;


# direct methods
.method public constructor <init>(Lde/telekom/epub/business/conditions/ConditionalCall;Lde/telekom/epub/business/conditions/ConditionalCall$ConditionalCallListener;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lde/telekom/epub/business/conditions/ConditionalCall$PositiveOnClickListener;->this$0:Lde/telekom/epub/business/conditions/ConditionalCall;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p2, p0, Lde/telekom/epub/business/conditions/ConditionalCall$PositiveOnClickListener;->listener:Lde/telekom/epub/business/conditions/ConditionalCall$ConditionalCallListener;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 79
    iget-object p2, p0, Lde/telekom/epub/business/conditions/ConditionalCall$PositiveOnClickListener;->listener:Lde/telekom/epub/business/conditions/ConditionalCall$ConditionalCallListener;

    invoke-interface {p2}, Lde/telekom/epub/business/conditions/ConditionalCall$ConditionalCallListener;->onConditionSuccess()V

    .line 80
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
