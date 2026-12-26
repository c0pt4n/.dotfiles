;;; -*- lexical-binding: t; -*-

(use-package flymake
  :ensure nil
  :hook
  (emacs-lisp-mode . flymake-mode)
  :custom
  (flymake-no-changes-timeout 0.3)
  (flymake-start-on-save-buffer t)
  (flymake-show-diagnostics-at-end-of-line 'short))

(use-package eldoc
  :ensure nil
  :custom
  (eldoc-idle-delay 0.2)
  (eldoc-echo-area-use-multiline-p t))

(use-package lsp-mode
  :commands (lsp lsp-deferred)
  :init
  (setopt lsp-keymap-prefix "C-c l")
  (defun my/lsp-prog-mode-setup ()
    "Start LSP for programming modes, excluding modes that should not use it."
    (unless (derived-mode-p 'emacs-lisp-mode 'makefile-mode)
      (lsp-deferred)))
  (defun my/lsp-completion-setup ()
    "Adjust local completion defaults for LSP completion."
    (setq-local completion-category-defaults
                (assoc-delete-all 'lsp-capf completion-category-defaults)))
  (defun my/lsp-breadcrumb-setup ()
    "Sync breadcrumb updates with Consult navigation hooks."
    (if lsp-headerline-breadcrumb-mode
        (add-hook 'consult-after-jump-hook #'lsp-headerline-check-breadcrumb nil t)
      (remove-hook 'consult-after-jump-hook #'lsp-headerline-check-breadcrumb t)))
  :hook ((prog-mode . my/lsp-prog-mode-setup)
         (lsp-mode . lsp-enable-which-key-integration)
         (lsp-completion-mode . my/lsp-completion-setup)
         (lsp-headerline-breadcrumb-mode . my/lsp-breadcrumb-setup))
  :custom
  (lsp-enable-on-type-formatting nil)
  (lsp-diagnostics-provider :flymake)
  (lsp-enable-file-watchers nil)
  (lsp-keep-workspace-alive nil)
  (lsp-log-io nil)
  (lsp-enable-xref t)
  (lsp-idle-delay 0.5)
  (lsp-enable-symbol-highlighting t)
  (lsp-enable-links t)
  (lsp-headerline-breadcrumb-enable t)
  (lsp-enable-suggest-server-download nil)
  (lsp-clients-typescript-max-ts-server-memory (* 2 1024))
  (lsp-nix-nixd-formatting-command ["nix" "fmt" "--" "--"])
  (lsp-tailwindcss-add-on-mode nil))

(use-package lsp-ui
  :commands lsp-ui-mode
  :custom
  (lsp-ui-doc-enable t)
  (lsp-ui-doc-show-with-cursor nil)
  (lsp-ui-doc-show-with-mouse nil)
  (lsp-ui-sideline-show-hover nil)
  (lsp-ui-sideline-update-mode 'line)
  (lsp-ui-sideline-show-diagnostics nil)
  (lsp-ui-sideline-show-code-actions nil))

(use-package dap-mode
  :commands dap-debug)

(provide 'config/lsp)
