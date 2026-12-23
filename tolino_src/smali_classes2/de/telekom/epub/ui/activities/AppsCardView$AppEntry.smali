.class final Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;
.super Ljava/lang/Object;
.source "AppsCardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AppsCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AppEntry"
.end annotation


# instance fields
.field icon:Landroid/graphics/drawable/Drawable;

.field intent:Landroid/content/Intent;

.field label:Ljava/lang/CharSequence;

.field subtitle:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lde/telekom/epub/ui/activities/AppsCardView$1;)V
    .registers 2

    .line 30
    invoke-direct {p0}, Lde/telekom/epub/ui/activities/AppsCardView$AppEntry;-><init>()V

    return-void
.end method
