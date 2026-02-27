;; ============================================================================
;; PACKAGE MANAGEMENT
;; ============================================================================

;; Load the package manager
(require 'package)

;; Add MELPA repository for community packages
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))

;; Initialize the package manager
(package-initialize)


;; ============================================================================
;; UI & APPEARANCE
;; ============================================================================

;; Hide the welcome screen that shows on startup
(setq inhibit-startup-message t)

;; Hide UI elements
(tool-bar-mode -1)    ; Hide toolbar with save/open/etc buttons
(menu-bar-mode -1)    ; Hide menu bar (File, Edit, etc.) - access with F10
(scroll-bar-mode -1)  ; Hide scroll bar

;; Disable the annoying bell/beep sound
(setq ring-bell-function 'ignore)

;; Set font family, size, and weight
(set-face-attribute 'default nil
                    :family "Source Code Pro"
                    :height 140
                    :weight 'light)

;; Theme
(load-theme 'doom-one t)


;; Save and restore window position and size
(setq desktop-restore-frames t)
(desktop-save-mode 1)

;; ============================================================================
;; EDITING BEHAVIOR
;; ============================================================================

;; Remove trailing whitespace on save
(add-hook 'before-save-hook #'delete-trailing-whitespace)

;; Don't create backup files (those ~ files that clutter directories)
(setq make-backup-files nil)

;; Better scrolling
;; (setq scroll-margin 8)           ; Keep 8 lines visible above/below cursor
;; (setq scroll-conservatively 101) ; Scroll one line at a time

;; Line length for M-q (fill-paragraph)
(setq-default fill-column 80)

;; Auto-close brackets, quotes, and markup
;; (electric-pair-mode 1)

;; Enable recent files tracking
(recentf-mode 1)
(setq recentf-max-menu-items 25)

;; ============================================================================
;; COMPLETION & NAVIGATION
;; ============================================================================

;; Vertico for vertical completion interface
(use-package vertico
  :ensure t
  :init
  (vertico-mode))

;; Which-key shows available keybindings
(use-package which-key
  :ensure t
  :config
  (which-key-mode))

;; ============================================================================
;; ORG MODE SETTINGS
;; ============================================================================

;; Visual improvements
(setq org-hide-emphasis-markers t)  ; Hide markup characters (*bold*, /italic/)
;; (setq org-cycle-separator-lines 1)  ; Don't hide 1 blank line before headings (avoids ... ellipsis)

;; Enable visual line mode for org files (word wrapping)
(add-hook 'org-mode-hook 'visual-line-mode)

;; Enable single-key navigation at heading starts (press ? at heading to see keys)
(setq org-use-speed-commands t)

;; Enable Markdown export (C-c C-e m m)
(require 'ox-md)

;; ============================================================================
;; KEY BINDINGS
;; ============================================================================

;; Quick access to init file
(global-set-key (kbd "C-c i")
                (lambda () (interactive) (find-file user-init-file)))

;; ============================================================================
;; AUTO-GENERATED CUSTOM VARIABLES (Don't edit manually)
;; ============================================================================

(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("6dcf1ca4c7432773084b9d52649ee5eb2c663131c4c06859f648dea98d9acb3e"
     "7e98dc1aa7f5db0557691da690c38d55e83ddd33c6d268205d66e430d57fb982"
     "5c7720c63b729140ed88cf35413f36c728ab7c70f8cd8422d9ee1cedeb618de5"
     "0325a6b5eea7e5febae709dab35ec8648908af12cf2d2b569bedc8da0a3a81c1" default))
 '(package-selected-packages nil))

(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
