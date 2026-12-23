package de.telekom.epub.ui.activities;

/** Compile-time stub for the stock BaseActivity (adds the launcher chrome on menu pages). */
public abstract class BaseActivity extends android.app.Activity {
    protected abstract int getRootViewId();
    protected abstract void onProgressDialogCancel();
    protected abstract void onWifiRequestCanceled();
    protected abstract void onWifiRequestSuccessful();
}
