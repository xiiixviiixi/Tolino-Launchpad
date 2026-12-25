.class final Lde/telekom/epub/ui/activities/UserFonts$Entry;
.super Ljava/lang/Object;
.source "UserFonts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lde/telekom/epub/ui/activities/UserFonts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final display:Ljava/lang/String;

.field final family:Ljava/lang/String;

.field final file:Ljava/io/File;

.field final path:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .registers 5

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lde/telekom/epub/ui/activities/UserFonts$Entry;->family:Ljava/lang/String;

    .line 33
    iput-object p2, p0, Lde/telekom/epub/ui/activities/UserFonts$Entry;->display:Ljava/lang/String;

    .line 34
    iput-object p3, p0, Lde/telekom/epub/ui/activities/UserFonts$Entry;->path:Ljava/lang/String;

    .line 35
    iput-object p4, p0, Lde/telekom/epub/ui/activities/UserFonts$Entry;->file:Ljava/io/File;

    .line 36
    return-void
.end method
