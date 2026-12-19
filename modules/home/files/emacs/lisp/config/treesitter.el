;;; -*- lexical-binding: t; -*-

(use-package treesit
  :ensure nil
  :init
  (setopt treesit-language-source-alist
          '((c           "https://github.com/tree-sitter/tree-sitter-c")
            (go          "https://github.com/tree-sitter/tree-sitter-go")
            (gomod       "https://github.com/camdencheek/tree-sitter-go-mod")
            (bash        "https://github.com/tree-sitter/tree-sitter-bash")
            (html        "https://github.com/tree-sitter/tree-sitter-html")
            (json        "https://github.com/tree-sitter/tree-sitter-json")
            (yaml        "https://github.com/ikatyang/tree-sitter-yaml")
            (markdown    "https://github.com/ikatyang/tree-sitter-markdown")
            (python      "https://github.com/tree-sitter/tree-sitter-python")
            (zig         "https://github.com/tree-sitter-grammars/tree-sitter-zig" "master" "src")
            (tsx         "https://github.com/tree-sitter/tree-sitter-typescript" "master" "tsx/src")
            (typescript  "https://github.com/tree-sitter/tree-sitter-typescript" "master" "typescript/src")
            (javascript  "https://github.com/tree-sitter/tree-sitter-javascript")
            (css         "https://github.com/tree-sitter/tree-sitter-css")
            (dockerfile  "https://github.com/camdencheek/tree-sitter-dockerfile")
            (nix          "https://github.com/nix-community/tree-sitter-nix")))
  (dolist (entry '(("\\.h\\'"      . c-ts-mode)
                   ("go\\.sum\\'"  . go-mod-ts-mode)))
    (add-to-list 'auto-mode-alist entry)))

(use-package treesit-auto
  :demand t
  :custom (treesit-auto-install 'prompt)
  :config
  (treesit-auto-add-to-auto-mode-alist 'all)
  (global-treesit-auto-mode))

(use-package nix-ts-mode
  :mode "\\.nix\\'")

(provide 'config/treesitter)
