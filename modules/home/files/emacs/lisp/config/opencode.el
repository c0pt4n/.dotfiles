;;; -*- lexical-binding: t; -*-

(use-package request
  :ensure t)

(use-package emacs-opencode
  :ensure (:host github :repo "jdormit/emacs-opencode")
  :init
  (require 'transient)
  (transient-define-prefix my/opencode-transient ()
    "OpenCode commands."
    [["Sessions"
      ("o" "Open / current session" opencode)
      ("s" "Project sessions table" opencode-sessions)
      ("p" "Pick any session" opencode-open-session)
      ("n" "New session" opencode-sessions-new)
      ("S" "Sessions sidebar" opencode-sessions-sidebar)]
     ["Prompt & Context"
      ("a" "Ask OpenCode" opencode-ask)
      ("x" "Ask with context" opencode-ask-contextual)
      ("c" "Send context to session" opencode-send-context-to-session)
      ("/" "Slash command" opencode-command)]
     ["Model & Agent"
      ("A" "Select agent (plan/build)" opencode-session-select-agent)
      ("m" "Select model" opencode-session-select-model)
      ("v" "Select variant" opencode-session-select-variant)
      ("r" "Toggle reasoning" opencode-session-toggle-reasoning)
      ("t" "Toggle tool output" opencode-session-toggle-tool-output)]
     ["Git / Magit & Server"
      ("d" "Session diff" opencode-magit-session-diff)
      ("D" "Turn diff" opencode-magit-turn-diff)
      ("g" "Magit status" opencode-magit-status)
      ("M" "MCP status" opencode-mcp-status)
      ("R" "Restart server" opencode-restart)]])

  (global-set-key (kbd "C-c o") #'my/opencode-transient)

  :config
  (with-eval-after-load 'evil
    (evil-set-initial-state 'emacs-opencode-session-mode 'insert)
    (evil-define-key 'normal emacs-opencode-session-mode-map
      (kbd "RET")     #'opencode-session-send-input
      (kbd "C-c C-c") #'opencode-session-send-input
      (kbd "C-c C-k") #'opencode-session-interrupt
      (kbd "TAB")     #'opencode-session-toggle-tool-output
      (kbd "z r")     #'opencode-session-toggle-reasoning
      (kbd "q")       #'quit-window))

  (add-to-list 'display-buffer-alist
               '((lambda (buffer-or-name _)
                   (string-prefix-p "*OpenCode:" (buffer-name (get-buffer buffer-or-name))))
                 (display-buffer-reuse-window display-buffer-in-side-window)
                 (side . right)
                 (slot . 1)
                 (window-width . 0.4))))

(provide 'config/opencode)
