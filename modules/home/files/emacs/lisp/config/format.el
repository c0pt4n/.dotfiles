;;; -*- lexical-binding: t; -*-

(setopt truncate-lines t
        indent-tabs-mode nil
        tab-width 4
        tab-always-indent 'complete
        save-interprogram-paste-before-kill t)
(add-hook 'before-save-hook #'delete-trailing-whitespace)

(use-package apheleia
  :config
  (add-to-list 'apheleia-formatters '(nix-fmt "nix" "fmt" "--" "--"))
  (dolist (entry '((emacs-lisp-mode . lisp-indent)
                   (nix-mode       . nix-fmt)
                   (nix-ts-mode    . nix-fmt)))
    (add-to-list 'apheleia-mode-alist entry)))

(provide 'config/format)
