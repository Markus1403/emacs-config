(require 'package)

(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")))

(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'use-package)
  (package-install 'use-package))

(require 'use-package)
(setq use-package-always-ensure t)

(setq byte-compile-warnings '(not docstrings))

(add-to-list 'load-path "~/.emacs.d/sensible-defaults")
(require 'sensible-defaults)

;; Font
(add-to-list 'default-frame-alist
             '(font . "Hack-12"))

;; Syntax highlight for Fasto Delete when IPS is done
;;(load-file "~/.emacs.d/fasto-mode.el")

(add-to-list 'load-path "~/.emacs.d/lisp")
(require 'fasto-mode)

;; Disable gui
(scroll-bar-mode 0)

;; Show line numbers
;;(global-display-line-numbers-mode t)

;; Line numbers in buttom
(line-number-mode 1)
(column-number-mode 1)

;; Better scrolling
(setq scroll-conservatively 101)

;; Use y/n instead of yes/no
(fset 'yes-or-no-p 'y-or-n-p)

;; Highlight current line
(global-hl-line-mode t)

;; electric pair mode
(electric-pair-mode 1)

;; Latex type shit
(setq TeX-auto-save t)
(setq TeX-parse-self t)
(setq-default TeX-master nil)

;; Packages

(use-package standard-themes
  :ensure t
  :init
   (standard-themes-take-over-modus-themes-mode 1)
  :bind
  (("<f5>" . modus-themes-rotate)
   ("C-<f5>" . modus-themes-select)
   ("M-<f5>" . modus-themes-load-random))
  :config
  ;; All customisations here.
  (setq modus-themes-mixed-fonts t)
  (setq modus-themes-italic-constructs t)
(modus-themes-load-theme 'standard-light))

(use-package which-key
  :config
  (which-key-mode))

;;(use-package exec-path-from-shell
  ;;:ensure t
  ;;:config
;;(exec-path-from-shell-initialize))


;; Corfu
;; Complete on TAB when appropriate
(setq tab-always-indent 'complete)

(use-package corfu
  :ensure t

  :init
  (global-corfu-mode)

  :custom
  (corfu-auto t)

  (corfu-cycle t)

  (corfu-count 20)

  (corfu-min-width 20)
  (corfu-max-width 80)
  (corfu-scroll-margin 2)

  (corfu-preview-current 'insert)

  (corfu-separator ?\s)

  (corfu-popupinfo-delay '(1.25 . 0.5))

  :config
  (corfu-popupinfo-mode)

  (corfu-history-mode))

;; save history for corfu
(use-package savehist
  :init
  (savehist-mode)

  :config
  (add-to-list 'savehist-additional-variables 'corfu-history))



;; Terminal-here for opening terminal in current dir
(require 'terminal-here)
(setq terminal-here-linux-terminal-command 'terminator)
(global-set-key (kbd "C-c t") #'terminal-here-launch)
(global-set-key (kbd "C-c T") #'terminal-here-project-launch)


;; Common Lisp
(use-package sly
  :ensure t
  :config
  (setq inferior-lisp-program "sbcl"))

(require 'treesit)

(add-to-list
 'treesit-language-source-alist
 '(c-sharp "https://github.com/tree-sitter/tree-sitter-c-sharp"))

(add-to-list 'auto-mode-alist '("\\.cs\\'" . csharp-ts-mode))

(use-package fsharp-mode
  :defer t
  :ensure t
  :hook (fsharp-mode . eglot-ensure))

(use-package eglot-fsharp
  :ensure t
  :after fsharp-mode
  :config
  (setq eglot-fsharp-server-install-dir "~/.dotnet/tools/"))

(use-package eglot
  :ensure t
  :config
  ;; Add language servers here - one for each language
  (add-to-list 'eglot-server-programs
               '(fsharp-mode . ("fsautocomplete" "--background-service-enabled")))
  (add-to-list 'eglot-server-programs
               '((c-mode c++-mode) . ("clangd")))
  (add-to-list 'eglot-server-programs '(csharp-ts-mode . ("csharp-ls")))
  ;; Add more languages below as needed:
  ;; (add-to-list 'eglot-server-programs '(python-mode . ("pyright-langserver" "--stdio")))
  ;; (add-to-list 'eglot-server-programs '(rust-mode . ("rust-analyzer")))
  ;; (add-to-list 'eglot-server-programs '(go-mode . ("gopls")))

  (setq eglot-ignored-server-capabilities '(:inlayHintProvider))
  ;; Auto-start for C files
  (add-hook 'c-mode-hook 'eglot-ensure)
  ;;(add-hook 'c++-mode-hook 'eglot-ensure)
  )

(add-hook 'csharp-ts-mode-hook #'eglot-ensure)


(setq c-basic-offset 4)



(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(auctex corfu eglot-fsharp exec-path-from-shell fireplace indent-bars
	    magit multiple-cursors sly standard-themes terminal-here
	    tree-sitter tree-sitter-langs treesit-auto which-key)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
