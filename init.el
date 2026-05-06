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
(load-file "~/.emacs.d/fasto-mode.el")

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

(use-package eglot
  :ensure t)

(use-package fsharp-mode
  :defer t
  :ensure t)

(use-package eglot-fsharp
  :ensure t
  :after fsharp-mode
  :config
  (setq eglot-fsharp-server-install-dir nil))

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(which-key)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
