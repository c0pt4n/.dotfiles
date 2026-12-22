;;; -*- lexical-binding: t; -*-

(use-package magit
  :hook (git-commit-mode . evil-insert-state)
  :commands (magit-status
             magit-git-current-branch
             magit-display-buffer-fullframe-status-v1
             magit-restore-window-configuration
             magit-push)
  :bind (:map magit-status-mode-map
              ("p" . magit-push)
              ("SPC" . nil)
              :map magit-log-mode-map
              ("SPC" . nil)
              :map magit-diff-mode-map
              ("SPC" . nil))
  :custom
  (magit-diff-refine-hunk 'all)
  (magit-diff-refine-ignore-whitespace t)
  (magit-display-buffer-function #'magit-display-buffer-fullframe-status-v1)
  (magit-bury-buffer-function #'magit-restore-window-configuration))

(use-package forge
  :after magit
  :demand t)

(use-package git-gutter
  :demand t
  :custom
  (git-gutter:update-interval 0.5)
  :config
  (global-git-gutter-mode 1))

(use-package git-gutter-fringe
  :after git-gutter
  :demand t
  :config
  (define-fringe-bitmap 'git-gutter-fr:added [224] nil nil '(center repeated))
  (define-fringe-bitmap 'git-gutter-fr:modified [224] nil nil '(center repeated))
  (define-fringe-bitmap 'git-gutter-fr:deleted [128 192 224 240] nil nil 'bottom))

(use-package git-modes
  :mode (("/\\.gitignore\\'" . gitignore-mode)
         ("/\\.gitconfig\\'" . gitconfig-mode)
         ("/\\.gitattributes\\'" . gitattributes-mode)))

(provide 'config/git)
