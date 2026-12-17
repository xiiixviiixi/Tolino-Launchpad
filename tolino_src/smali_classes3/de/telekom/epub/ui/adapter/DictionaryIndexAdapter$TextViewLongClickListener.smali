.class Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;
.super Ljava/lang/Object;
.source "DictionaryIndexAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TextViewLongClickListener"
.end annotation


# instance fields
.field private final index:I

.field final synthetic this$0:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;


# direct methods
.method private constructor <init>(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;I)V
    .locals 0

    .line 70
    iput-object p1, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;->this$0:Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput p2, p0, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;->index:I

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;ILde/telekom/epub/ui/adapter/DictionaryIndexAdapter$1;)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter$TextViewLongClickListener;-><init>(Lde/telekom/epub/ui/adapter/DictionaryIndexAdapter;I)V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
