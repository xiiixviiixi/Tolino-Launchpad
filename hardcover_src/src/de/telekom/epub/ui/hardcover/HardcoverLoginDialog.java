package de.telekom.epub.ui.hardcover;

import android.app.Activity;
import android.app.Dialog;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.Gravity;
import android.view.LayoutInflater;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.TextView;

import org.json.JSONObject;

/** Modal that signs in to Hardcover with the user's API token. */
final class HardcoverLoginDialog {
    private static final String TAG = "TOLINO_HARDCOVER";

    private final Activity activity;
    private final Runnable onLoggedIn;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private Dialog dialog;
    private View rootView;
    private boolean busy = false;
    private boolean done = false;

    private HardcoverLoginDialog(Activity activity, Runnable onLoggedIn) {
        this.activity = activity;
        this.onLoggedIn = onLoggedIn;
    }

    static void show(Activity activity, Runnable onLoggedIn) {
        if (activity == null || activity.isFinishing()) return;
        new HardcoverLoginDialog(activity, onLoggedIn).open();
    }

    private void open() {
        int layout = HardcoverUi.res(activity, "dialog_hardcover_login", "layout");
        if (layout == 0) return;
        rootView = LayoutInflater.from(activity).inflate(layout, null);
        final EditText tokenInput = (EditText) rootView.findViewById(
                HardcoverUi.id(activity, "hardcover_login_token"));
        final TextView status = (TextView) rootView.findViewById(
                HardcoverUi.id(activity, "hardcover_login_status"));
        final TextView submit = (TextView) rootView.findViewById(
                HardcoverUi.id(activity, "hardcover_login_submit"));
        View cancel = rootView.findViewById(HardcoverUi.id(activity, "hardcover_login_cancel"));
        View close = rootView.findViewById(HardcoverUi.id(activity, "hardcover_login_close"));

        String saved = HardcoverPrefs.token(activity);
        if (tokenInput != null && saved.length() > 0) tokenInput.setText(saved);

        View.OnClickListener dismissClick = new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dismiss();
            }
        };
        if (cancel != null) cancel.setOnClickListener(dismissClick);
        if (close != null) close.setOnClickListener(dismissClick);
        if (submit != null) {
            submit.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    final String token = tokenInput == null ? ""
                            : tokenInput.getText().toString().trim();
                    if (token.length() == 0) {
                        if (status != null) status.setText("Paste your Hardcover API token first.");
                        return;
                    }
                    if (busy) return;
                    busy = true;
                    HardcoverUi.setEnabledLook(submit, false);
                    if (status != null) status.setText("Checking token...");
                    try {
                        InputMethodManager imm = (InputMethodManager) activity
                                .getSystemService(Activity.INPUT_METHOD_SERVICE);
                        if (imm != null && tokenInput != null) {
                            imm.hideSoftInputFromWindow(tokenInput.getWindowToken(), 0);
                        }
                    } catch (Throwable ignored) {
                    }
                    Thread thread = new Thread(new Runnable() {
                        @Override
                        public void run() {
                            JSONObject me = null;
                            String error = null;
                            try {
                                me = HardcoverClient.me(token);
                            } catch (Throwable t) {
                                error = t.getMessage() == null ? t.toString() : t.getMessage();
                            }
                            final JSONObject fme = me;
                            final String ferror = error;
                            handler.post(new Runnable() {
                                @Override
                                public void run() {
                                    busy = false;
                                    if (rootView == null || activity.isFinishing()) return;
                                    HardcoverUi.setEnabledLook(submit, true);
                                    if (fme != null && fme.optInt("id", 0) > 0) {
                                        HardcoverPrefs.saveLogin(activity, token,
                                                String.valueOf(fme.optInt("id", 0)),
                                                fme.optString("username", ""),
                                                fme.optInt("account_privacy_setting_id", 1));
                                        done = true;
                                        dismiss();
                                        if (onLoggedIn != null) onLoggedIn.run();
                                    } else {
                                        if (status != null) {
                                            status.setText(ferror != null && ferror.length() > 0
                                                    ? ferror
                                                    : "Login failed. Check the API token.");
                                        }
                                        if (rootView != null) HardcoverUi.fullRefresh(rootView, false);
                                    }
                                }
                            });
                        }
                    }, "HardcoverLogin");
                    thread.setDaemon(true);
                    thread.start();
                }
            });
        }

        dialog = new Dialog(activity, android.R.style.Theme_Holo_Light_Dialog);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dialog.setContentView(rootView);
        dialog.setCanceledOnTouchOutside(true);
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override
            public void onDismiss(DialogInterface d) {
                rootView = null;
            }
        });
        try {
            dialog.show();
            Window w = dialog.getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
                w.setGravity(Gravity.CENTER);
                int width = activity.getResources().getDisplayMetrics().widthPixels
                        - HardcoverUi.px(activity, 40f);
                w.setLayout(width, WindowManager.LayoutParams.WRAP_CONTENT);
            }
        } catch (Throwable t) {
            Log.w(TAG, "login dialog failed: " + t);
        }
    }

    private void dismiss() {
        if (dialog != null) {
            try {
                dialog.dismiss();
                return;
            } catch (Throwable ignored) {
            }
        }
    }
}
