.class public Lde/telekom/epub/reader/renderingengine/readium/ReadiumConstants;
.super Ljava/lang/Object;
.source "ReadiumConstants.java"


# static fields
.field static final ASSET_PREFIX:Ljava/lang/String; = "file:///android_asset/readium-shared-js/"

.field static final CUSTOM_FONT_DIR:Ljava/lang/String; = "customFont/"

.field static final HYPHENATORPATTERNDIR:Ljava/lang/String; = "hyphenator/patterns/"

.field static final INJECT_EPUB_RSO_SCRIPT_1:Ljava/lang/String; = "window.readium_set_epubReadingSystem = function (obj/*, obj2*/) {\nwindow.navigator.epubReadingSystem = obj;\nwindow.readium_set_epubReadingSystem = undefined;\nvar el1 = document.getElementById(\"readium_epubReadingSystem_inject1\");\nif (el1 && el1.parentNode) { el1.parentNode.removeChild(el1); }\nvar el2 = document.getElementById(\"readium_epubReadingSystem_inject2\");\nif (el2 && el2.parentNode) { el2.parentNode.removeChild(el2); }\n};"

.field static final INJECT_EPUB_RSO_SCRIPT_2:Ljava/lang/String; = "var epubRSInject =\nfunction(win) {\nvar ret = \'\';\nret += win.location.href;\nret += \' ---- \';\nif (win.frames)\n{\nfor (var i = 0; i < win.frames.length; i++)\n{\nvar iframe = win.frames[i];\nret += \' IFRAME \';\nif (iframe.readium_set_epubReadingSystem)\n{\nret += \' EPBRS \';\niframe.readium_set_epubReadingSystem(window.navigator.epubReadingSystem/*, window.TextSelection*/);\n}\nret += epubRSInject(iframe);\n}\n}\nreturn ret;\n};\nepubRSInject(window);"

.field static final INJECT_HEAD_EPUB_RSO_1:Ljava/lang/String; = "<script id=\"readium_epubReadingSystem_inject1\" type=\"text/javascript\">\n//<![CDATA[\nwindow.readium_set_epubReadingSystem = function (obj/*, obj2*/) {\nwindow.navigator.epubReadingSystem = obj;\nwindow.readium_set_epubReadingSystem = undefined;\nvar el1 = document.getElementById(\"readium_epubReadingSystem_inject1\");\nif (el1 && el1.parentNode) { el1.parentNode.removeChild(el1); }\nvar el2 = document.getElementById(\"readium_epubReadingSystem_inject2\");\nif (el2 && el2.parentNode) { el2.parentNode.removeChild(el2); }\n};\n//]]>\n</script>"

.field static final INJECT_HEAD_EPUB_RSO_2:Ljava/lang/String; = "<script id=\"readium_epubReadingSystem_inject2\" type=\"text/javascript\" src=\"/%d/readium_epubReadingSystem_inject.js\"> </script>"

.field static final INJECT_HEAD_EPUB_RSO_WEB_VIEW_MARKER:Ljava/lang/String; = "<script src=\'customHyphenator.js\'></script>\n"

.field static final INJECT_HEAD_MATHJAX:Ljava/lang/String; = "<script type=\"text/javascript\" src=\"/readium_MathJax.js\"> </script>"

.field static final PAYLOAD_ANNOTATIONS_CSS_ASSET:Ljava/lang/String; = "reader-payloads/annotations.css"

.field static final PAYLOAD_FONT_JAVASCRIPT:Ljava/lang/String; = "reader-payloads/fonts.js"

.field static final PAYLOAD_MATHJAX_ASSET:Ljava/lang/String; = "reader-payloads/MathJax.js"

.field static final READER_PAYLOADS_FOLDER:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final READER_SKELETON:Ljava/lang/String; = "http://127.0.0.1:8080/reader.html"

.field static final READIUM_SHARED_JS_FOLDER:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final ROOT_URL:Ljava/lang/String; = "http://127.0.0.1:8080/"


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    const-string v1, "readium_MathJax.js"

    const-string v2, "Text/reader-payloads/fonts.js"

    const-string v3, "readium_Annotations.css"

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumConstants;->READER_PAYLOADS_FOLDER:Ljava/util/List;

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    const-string v1, "reader.html"

    const-string v2, "builds/single-bundle/readium-shared-js_all.js"

    const-string v3, "epubReadingSystem.js"

    const-string v4, "host_app_feedback.js"

    const-string v5, "builds/css/sdk.css"

    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lde/telekom/epub/reader/renderingengine/readium/ReadiumConstants;->READIUM_SHARED_JS_FOLDER:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static getBoldFontFaceString(Lde/telekom/epub/ui/types/FontType;)Ljava/lang/String;
    .locals 2

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "@font-face {\n\tfont-family: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\';\n\tsrc:\n\t\turl(\'customFont"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 105
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileBold()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\');\n\tfont-weight: bold;\n\tfont-style: normal;\n}\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static getBoldItalicFontFaceString(Lde/telekom/epub/ui/types/FontType;)Ljava/lang/String;
    .locals 2

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "@font-face {\n\tfont-family: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\';\n\tsrc:\n\t\turl(\'customFont"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileBoldItalic()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\');\n\tfont-weight: bold;\n\tfont-style: italic;\n}\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static getItalicFontFaceString(Lde/telekom/epub/ui/types/FontType;)Ljava/lang/String;
    .locals 2

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "@font-face {\n\tfont-family: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\';\n\tsrc:\n\t\turl(\'customFont"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileItalic()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\');\n\tfont-weight: normal;\n\tfont-style: italic;\n}\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static getRegularFontFaceString(Lde/telekom/epub/ui/types/FontType;)Ljava/lang/String;
    .locals 2

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "@font-face {\n\tfont-family: \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\';\n\tsrc:\n\t\turl(\'customFont"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    invoke-virtual {p0}, Lde/telekom/epub/ui/types/FontType;->getFileRegular()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\');\n\tfont-weight: normal;\n\tfont-style: normal;\n}\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
