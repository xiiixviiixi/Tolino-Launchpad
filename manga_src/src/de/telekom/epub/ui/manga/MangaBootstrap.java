package de.telekom.epub.ui.manga;

/** Public entry point so the launcher can keep the Manga folder present. */
public final class MangaBootstrap {
    private static boolean checkedAtStartup = false;

    private MangaBootstrap() {}

    /** Runs once per launcher process start, not on every home resume. */
    public static void ensureRootAtStartup() {
        if (checkedAtStartup) return;
        checkedAtStartup = MangaStore.ensureRoot();
        AniListStore.pruneDiscoverCache();
    }
}
