.class final Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;
.super Ljava/lang/Object;
.source "AppsSimpleView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/AppsSimpleView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field final icon:Landroid/graphics/drawable/Drawable;

.field final intent:Landroid/content/Intent;

.field final label:Ljava/lang/String;

.field final launcherPage:I

.field final section:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;)V
    .registers 11

    .line 44
    const/4 v5, -0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;I)V

    .line 45
    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Landroid/content/Intent;I)V
    .registers 6

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;->section:Ljava/lang/String;

    .line 49
    iput-object p2, p0, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;->label:Ljava/lang/String;

    .line 50
    iput-object p3, p0, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;->icon:Landroid/graphics/drawable/Drawable;

    .line 51
    iput-object p4, p0, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;->intent:Landroid/content/Intent;

    .line 52
    iput p5, p0, Lde/telekom/epub/ui/activities/AppsSimpleView$Entry;->launcherPage:I

    .line 53
    return-void
.end method
