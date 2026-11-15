;;; early-init.el --- Runs before the first frame is drawn -*- lexical-binding: t; -*-

;; Anything that shapes the window itself goes here, so the frame opens in its
;; final form instead of flickering through the defaults.

;; The compiler bundled with Emacs.app misreads the macOS version on macOS 26
;; and later, and every background native compile fails with a warning. Naming
;; a deployment target it understands fixes that. Must be set before the first
;; compile starts, hence here.
(when (eq system-type 'darwin)
  (setenv "MACOSX_DEPLOYMENT_TARGET" "11.0"))

(push '(tool-bar-lines . 0) default-frame-alist)
(push '(vertical-scroll-bars) default-frame-alist)

;; The font belongs here, not in init.el: changing it after the frame exists
;; makes Emacs resize the frame to keep the same number of columns and rows,
;; which both jumps the window at startup and undoes the restored size below.
(push '(font . "JetBrains Mono-17") default-frame-alist)

;; Open at 120x42 the first time; after that, where the frame was last left.
;; init.el saves the geometry to this file on exit. It lives in the generated
;; config directory, so each machine remembers its own.
(defvar oinam/frame-file (expand-file-name "frame.eld" user-emacs-directory)
  "Where the last frame size and position are saved.")

(let ((saved (and (file-readable-p oinam/frame-file)
                  (with-temp-buffer
                    (insert-file-contents oinam/frame-file)
                    (ignore-errors (read (current-buffer)))))))
  (dolist (param (or saved '((width . 120) (height . 42))))
    (push param default-frame-alist)))

;; Resize by pixel, not by character cell, so the frame fills tiled layouts.
(setq frame-resize-pixelwise t)

;;; early-init.el ends here
