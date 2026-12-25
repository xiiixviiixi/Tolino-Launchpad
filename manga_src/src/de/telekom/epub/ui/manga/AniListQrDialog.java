package de.telekom.epub.ui.manga;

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
import android.view.ViewGroup;
import android.view.Window;
import android.widget.ImageView;
import android.widget.TextView;

/** Small popup that shows the one-time AniList login QR code and its address. */
final class AniListQrDialog {
    private static final String TAG = "TOLINO_ANILIST";
    private static final String WAIT_HINT =
            "Scan the QR code, or open the address on a phone or PC on the same Wi-Fi. "
                    + "It works for 5 minutes.";

    private final Activity activity;
    private final Runnable onChanged;
    private final Handler handler = new Handler(Looper.getMainLooper());

    private Dialog dialog;
    private View rootView;
    private TextView statusView;
    private ImageView qrView;
    private TextView urlView;
    private TextView hintView;
    private AniListAuth.Session session;
    private int sessionGen = 0;
    private boolean destroyed = false;

    private AniListQrDialog(Activity activity, Runnable onChanged) {
        this.activity = activity;
        this.onChanged = onChanged;
    }

    static void show(Activity activity, Runnable onChanged) {
        if (activity == null || activity.isFinishing()) return;
        new AniListQrDialog(activity, onChanged).open();
    }

    private void open() {
        AniListStore.init(activity);
        int layout = MangaUi.res(activity, "dialog_anilist_qr", "layout");
        if (layout == 0) {
            Log.e(TAG, "dialog_anilist_qr layout missing");
            return;
        }
        rootView = LayoutInflater.from(activity).inflate(layout, null);
        statusView = (TextView) rootView.findViewById(MangaUi.id(activity, "anilist_qr_status"));
        qrView = (ImageView) rootView.findViewById(MangaUi.id(activity, "anilist_qr_image"));
        urlView = (TextView) rootView.findViewById(MangaUi.id(activity, "anilist_qr_url"));
        hintView = (TextView) rootView.findViewById(MangaUi.id(activity, "anilist_qr_hint"));
        View close = rootView.findViewById(MangaUi.id(activity, "anilist_qr_close"));
        if (close != null) {
            close.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dismiss();
                }
            });
        }

        dialog = new Dialog(activity, android.R.style.Theme_Holo_Light_Dialog);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dialog.setContentView(rootView);
        dialog.setCanceledOnTouchOutside(false);
        dialog.setOnDismissListener(new DialogInterface.OnDismissListener() {
            @Override
            public void onDismiss(DialogInterface d) {
                handleDismiss();
            }
        });
        try {
            dialog.show();
            Window w = dialog.getWindow();
            if (w != null) {
                w.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
                w.setGravity(Gravity.CENTER);
                int width = activity.getResources().getDisplayMetrics().widthPixels
                        - MangaUi.px(activity, 40f);
                w.setLayout(width, ViewGroup.LayoutParams.WRAP_CONTENT);
            }
        } catch (Throwable t) {
            Log.w(TAG, "AniList QR dialog show failed: " + t);
            return;
        }
        startLogin();
    }

    private void startLogin() {
        if (destroyed) return;
        stopSession();
        if (AniListAuth.clientId().length() == 0) {
            showMessage("AniList Client ID is not set. Close this popup and add the public Client ID.");
            return;
        }
        if (statusView != null) statusView.setText("Starting phone page...");
        showQr("");
        setHint("Preparing the local page for your phone or PC.");
        refreshScreen();

        final int gen = ++sessionGen;
        AniListAuth.Session s = AniListAuth.startLogin(activity.getApplicationContext(),
                new AniListAuth.LoginListener() {
                    @Override
                    public void onStarted(final String url) {
                        handler.post(new Runnable() {
                            @Override
                            public void run() {
                                if (destroyed || gen != sessionGen) return;
                                if (statusView != null) statusView.setText("Waiting for your phone...");
                                showQr(url);
                                setHint(WAIT_HINT);
                                refreshScreen();
                            }
                        });
                    }

                    @Override
                    public void onChecking() {
                        handler.post(new Runnable() {
                            @Override
                            public void run() {
                                if (destroyed || gen != sessionGen) return;
                                if (statusView != null) statusView.setText("Checking token...");
                                setHint("Wait while the Tolino checks the token from your phone.");
                                refreshScreen();
                            }
                        });
                    }

                    @Override
                    public void onRejected(final String message) {
                        handler.post(new Runnable() {
                            @Override
                            public void run() {
                                if (destroyed || gen != sessionGen) return;
                                if (statusView != null) statusView.setText("Try again on your phone");
                                String note = message == null || message.length() == 0
                                        ? "" : message + "\n\n";
                                setHint(note + "Check the token and try again on the phone page.");
                                refreshScreen();
                            }
                        });
                    }

                    @Override
                    public void onConnected(final String viewerName) {
                        handler.post(new Runnable() {
                            @Override
                            public void run() {
                                if (destroyed || gen != sessionGen) return;
                                session = null;
                                if (statusView != null) {
                                    statusView.setText("Connected as " + viewerName);
                                }
                                showQr("");
                                setHint("You can close this popup.");
                                notifyChanged();
                                refreshScreen();
                            }
                        });
                    }

                    @Override
                    public void onExpired() {
                        handler.post(new Runnable() {
                            @Override
                            public void run() {
                                if (destroyed || gen != sessionGen) return;
                                session = null;
                                if (statusView != null) statusView.setText("Phone page expired");
                                showQr("");
                                setHint("Close this popup and tap CONNECT again.");
                                refreshScreen();
                            }
                        });
                    }

                    @Override
                    public void onError(final String message) {
                        handler.post(new Runnable() {
                            @Override
                            public void run() {
                                if (destroyed || gen != sessionGen) return;
                                session = null;
                                showMessage(message);
                            }
                        });
                    }
                });
        session = s;
    }

    private void showMessage(String message) {
        if (statusView != null) statusView.setText(message);
        showQr("");
        setHint("");
        refreshScreen();
    }

    private void showQr(String url) {
        boolean hasUrl = url != null && url.length() > 0;
        if (qrView != null) {
            if (hasUrl) {
                try {
                    qrView.setImageBitmap(AniListQr.render(url, 8));
                    qrView.setVisibility(View.VISIBLE);
                } catch (Throwable t) {
                    Log.w(TAG, "AniList QR render failed: " + t);
                    qrView.setImageDrawable(null);
                    qrView.setVisibility(View.GONE);
                }
            } else {
                qrView.setImageDrawable(null);
                qrView.setVisibility(View.GONE);
            }
        }
        if (urlView != null) {
            if (hasUrl) {
                urlView.setText(url);
                urlView.setVisibility(View.VISIBLE);
            } else {
                urlView.setText("");
                urlView.setVisibility(View.GONE);
            }
        }
    }

    private void setHint(String text) {
        if (hintView == null) return;
        if (text != null && text.length() > 0) {
            hintView.setText(text);
            hintView.setVisibility(View.VISIBLE);
        } else {
            hintView.setText("");
            hintView.setVisibility(View.GONE);
        }
    }

    private void stopSession() {
        sessionGen++;
        AniListAuth.Session s = session;
        session = null;
        if (s != null) s.stop();
    }

    private void refreshScreen() {
        if (rootView == null) return;
        rootView.post(new Runnable() {
            @Override
            public void run() {
                if (!destroyed) EinkRefresh.fullRefresh(rootView, false);
            }
        });
    }

    private void notifyChanged() {
        if (onChanged == null) return;
        try {
            onChanged.run();
        } catch (Throwable ignored) {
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
        handleDismiss();
    }

    private void handleDismiss() {
        if (destroyed) return;
        destroyed = true;
        stopSession();
        notifyChanged();
    }
}
