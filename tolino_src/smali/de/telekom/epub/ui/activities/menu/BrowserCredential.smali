.class public Lde/telekom/epub/ui/activities/menu/BrowserCredential;
.super Ljava/lang/Object;
.source "BrowserCredential.java"


# instance fields
.field public extra:Ljava/lang/String;

.field public extraId:Ljava/lang/String;

.field public formId:Ljava/lang/String;

.field public hostname:Ljava/lang/String;

.field public password:Ljava/lang/String;

.field public passwordId:Ljava/lang/String;

.field public username:Ljava/lang/String;

.field public usernameId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 4
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->hostname:Ljava/lang/String;

    .line 5
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->username:Ljava/lang/String;

    .line 6
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->password:Ljava/lang/String;

    .line 7
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->formId:Ljava/lang/String;

    .line 8
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->usernameId:Ljava/lang/String;

    .line 9
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->passwordId:Ljava/lang/String;

    .line 10
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->extraId:Ljava/lang/String;

    .line 11
    iput-object v0, p0, Lde/telekom/epub/ui/activities/menu/BrowserCredential;->extra:Ljava/lang/String;

    return-void
.end method
