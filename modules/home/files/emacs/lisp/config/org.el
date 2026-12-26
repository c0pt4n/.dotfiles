;;; -*- lexical-binding: t; -*-

(use-package org
  :ensure nil
  :hook
  (org-mode . display-line-numbers-mode)
  (org-mode . org-indent-mode)
  :init
  (setq org-directory "~/src/notes")
  (setq org-agenda-files (list (expand-file-name "agenda.org" org-directory))
        org-log-done 'time
        org-refile-targets '((org-agenda-files :maxlevel . 3))
        org-refile-use-outline-path 'file
        org-outline-path-complete-in-steps nil
        org-capture-templates
        `(("t" "Task" entry
            (file+headline ,(expand-file-name "agenda.org" org-directory) "Tasks")
            "* TODO %?\n  %a")
           ("n" "Note" entry
            (file+headline ,(expand-file-name "notes.org" org-directory) "Notes")
            "* %?\n  %U")
           ("l" "Link" entry
            (file+headline ,(expand-file-name "notes.org" org-directory) "Links")
            "* %? :link:\n  %U\n  %a")))
  :config
  (setq org-edit-src-content-indentation 0
        org-hide-leading-stars           t
		org-return-follows-link          t)
  (require 'org-tempo)
  (add-to-list 'org-structure-template-alist '("el" . "src emacs-lisp"))
  (add-to-list 'org-structure-template-alist '("go" . "src go"))
  (add-to-list 'org-structure-template-alist '("sh" . "src sh"))
  (add-to-list 'org-structure-template-alist '("py" . "src python"))
  (require 'ob-shell)
  (require 'ob-python)
  (require 'ob-C)
  (org-babel-do-load-languages
   'org-babel-load-languages
   '((shell      . t)
     (emacs-lisp . t)
     (python     . t)
     (C          . t))))

(use-package org-modern
  :hook (org-mode . org-modern-mode)
  :init
  (setopt
   org-modern-star 'replace
   org-modern-replace-stars '("●" "○" "◆" "◇" "▸")))

(use-package org-appear
  :hook (org-mode . org-appear-mode)
  :custom
  (org-appear-autolinks t)
  (org-appear-autoemphasis t)
  (org-appear-autosubmarkers t)
  (org-appear-trigger 'always))

(use-package hide-mode-line
  :commands (hide-mode-line-mode))

(use-package visual-fill-column
  :custom
  (visual-fill-column-width 110)
  (visual-fill-column-center-text t))

(use-package org-present
  :init
  (defun my/org-present-enter ()
    (org-display-inline-images)
    (org-present-read-only)
    (hide-mode-line-mode 1)
    (visual-line-mode 1)
    (visual-fill-column-mode 1)
    (display-line-numbers-mode 0))
  (defun my/org-present-slide (&rest _)
    (org-overview)
    (org-show-entry)
    (org-show-children))
  (defun my/org-present-quit ()
    (org-remove-inline-images)
    (org-present-read-write)
    (hide-mode-line-mode 0)
    (visual-fill-column-mode 0)
    (visual-line-mode 0)
    (display-line-numbers-mode 1))
  :hook ((org-present-mode . my/org-present-enter)
         (org-present-mode-quit . my/org-present-quit))
  :config
  (add-to-list 'org-present-after-navigate-functions #'my/org-present-slide))

(use-package toc-org
  :after org
  :commands toc-org-enable
  :hook
  (org-mode . toc-org-enable))

(use-package hl-todo
  :hook
  ((org-mode . hl-todo-mode)
   (prog-mode . hl-todo-mode)))

(use-package org-download
  :after org
  :hook ((org-mode . org-download-enable))
  :config
  (setopt org-download-heading-lvl nil
          org-download-timestamp "%Y%m%d-%H%M%S_"
          org-download-image-dir (expand-file-name "attachments" org-directory)))

;; The :hook above sits inside :after org, so it does not run until org
;; loads.  Dired integration has to be in place at init.
(add-hook 'dired-mode-hook #'org-download-enable)

(use-package org-roam
  :after org
  :hook (org-mode . org-roam-db-autosync-mode)
  :commands (org-roam-node-find
			 org-roam-node-insert
			 org-roam-dailies-goto-today
			 org-roam-buffer-toggle
			 org-roam-db-sync
			 org-roam-capture)
  :init
  (setq org-roam-directory (expand-file-name "roam" org-directory))
  (setq org-roam-database-connector 'sqlite-builtin
		org-roam-completion-everywhere t
		org-roam-db-location (expand-file-name "org-roam.db" org-roam-directory)
		org-roam-v2-ack t)
  :config
  (unless (file-exists-p org-roam-directory)
	(make-directory org-roam-directory t)))

(use-package org-roam-ui
  :commands (org-roam-ui-mode org-roam-ui-open)
  :config
  (setq org-roam-ui-sync-theme t
		org-roam-ui-follow t
		org-roam-ui-update-on-save t
		org-roam-ui-open-on-start nil))

(use-package ox-md
  :ensure nil
  :after ox
  :demand t)

(use-package ox-typst
  :vc (:url "https://github.com/jmpunkt/ox-typst" :rev :newest)
  :after ox
  :demand t)

(provide 'config/org)
