;;; -*- lexical-binding: t; -*-

(setq package-enable-at-startup nil)
(setenv "LSP_USE_PLISTS" "true")
(setopt inhibit-startup-screen t
        initial-scratch-message nil
        frame-inhibit-implied-resize t
        inhibit-x-resources t
        native-comp-async-report-warnings-errors 'silent
        line-spacing 0.12
        use-file-dialog nil
        use-dialog-box nil
        cursor-type 'box
        cursor-in-non-selected-windows nil)

(when (fboundp 'tool-bar-mode)
  (tool-bar-mode -1))
(when (fboundp 'scroll-bar-mode)
  (scroll-bar-mode -1))
(menu-bar-mode -1)

(unless noninteractive
  ;; In PGTK, this timeout introduces latency. Reducing it from the default 0.1
  ;; improves responsiveness of childframes and related packages.
  (when (boundp 'pgtk-wait-for-event-timeout)
    (setq pgtk-wait-for-event-timeout 0.001)))

;; UTF-8
(set-language-environment "UTF-8")
(set-charset-priority 'unicode)
(setq locale-coding-system 'utf-8)
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)
(set-selection-coding-system 'utf-8)
(prefer-coding-system 'utf-8)

(set-face-attribute 'default nil :family "monospace" :height 130)
(set-face-attribute 'fixed-pitch nil :family "monospace")
(set-face-attribute 'variable-pitch nil :family "sans-serif")
(set-face-attribute 'font-lock-comment-face nil :slant 'italic)
(set-face-attribute 'font-lock-keyword-face nil :slant 'italic)
(set-face-attribute 'mouse nil :background "#ffffcc" :inherit 'highlight)
(when (fboundp 'set-fontset-font)
  (set-fontset-font t 'emoji (font-spec :family "emoji") nil 'prepend))
