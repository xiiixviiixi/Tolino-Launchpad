.class public interface abstract Lde/telekom/epub/dom/interfaces/Document;
.super Ljava/lang/Object;
.source "Document.java"


# virtual methods
.method public abstract close()V
.end method

.method public abstract findText(Ljava/lang/String;Lde/telekom/epub/dom/interfaces/Location;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lde/telekom/epub/dom/interfaces/Location;",
            ")",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/dom/interfaces/Location;",
            "Lde/telekom/epub/dom/interfaces/Location;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract findTextBetween(Ljava/lang/String;Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lde/telekom/epub/dom/interfaces/Location;",
            "Lde/telekom/epub/dom/interfaces/Location;",
            ")",
            "Ljava/util/List<",
            "Landroid/util/Pair<",
            "Lde/telekom/epub/dom/interfaces/Location;",
            "Lde/telekom/epub/dom/interfaces/Location;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract getAuthor()Ljava/lang/String;
.end method

.method public abstract getCreationDate()Ljava/lang/String;
.end method

.method public abstract getCurrentLocation()Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract getCurrentLocationUnmanaged()Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract getCurrentPageHeight()D
.end method

.method public abstract getCurrentPageWidth()D
.end method

.method public abstract getDocumentCurrentPage()D
.end method

.method public abstract getEndOfDocumentLocation()Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract getExpirationDate()J
.end method

.method public abstract getLanguage()Ljava/lang/String;
.end method

.method public abstract getLoanID()Ljava/lang/String;
.end method

.method public abstract getLocationFromBookmark(Ljava/lang/String;)Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract getLocationFromPagePosition(D)Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getPageCount()D
.end method

.method public abstract getPageDimension(D)Lde/telekom/epub/dom/PageDimension;
.end method

.method public abstract getScreenBeginningLocation()Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract getScreenEndLocation()Lde/telekom/epub/dom/interfaces/Location;
.end method

.method public abstract getText(Lde/telekom/epub/dom/interfaces/Location;Lde/telekom/epub/dom/interfaces/Location;)Ljava/lang/String;
.end method

.method public abstract getTitle()Ljava/lang/String;
.end method

.method public abstract getTocEntries(Lde/telekom/epub/business/beans/BeanDeliverable;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lde/telekom/epub/business/beans/BeanDeliverable;",
            ")",
            "Ljava/util/List<",
            "Lde/telekom/epub/business/beans/BeanTocEntry;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getTocEntryCurrent(Z)Lde/telekom/epub/business/beans/BeanTocEntry;
.end method

.method public abstract getTocEntryNext(Z)Lde/telekom/epub/business/beans/BeanTocEntry;
.end method

.method public abstract getTocEntryPrevious(Z)Lde/telekom/epub/business/beans/BeanTocEntry;
.end method

.method public abstract getTocPageNext(Z)D
.end method

.method public abstract getTocPageNextRelativeTo(D)D
.end method

.method public abstract getTocPagePrevious(Z)D
.end method

.method public abstract getTocPagePreviousRelativeTo(D)D
.end method

.method public abstract isOpen()Z
.end method

.method public abstract isPageInLastChapter(D)Z
.end method

.method public abstract navigateToLocation(Lde/telekom/epub/dom/interfaces/Location;)V
.end method

.method public abstract navigateToPage(D)Z
.end method

.method public abstract nextScreen()V
.end method

.method public abstract open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract open(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract openKoboDRMBook(Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Z)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Z)Z"
        }
    .end annotation
.end method

.method public abstract previousScreen()V
.end method

.method public abstract setCurrentLocation(Lde/telekom/epub/dom/interfaces/Location;)V
.end method

.method public abstract setName(Ljava/lang/String;)V
.end method

.method public abstract showPageNumbers(Z)V
.end method
