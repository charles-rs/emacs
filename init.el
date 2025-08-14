;;; package --- csherk's .emacs file
;;; Commentary:
;;; this predates my time at hrt so some of it is not relevant to work
;;; Code:
(require 'package)


(add-to-list 'package-archives '("melpa" . "http://melpa.org/packages/") t)
(add-to-list 'package-archives '("melpa-stable" . "http://stable.melpa.org/packages/") t)
(add-to-list 'package-archives '("gnu" . "http://elpa.gnu.org/packages/") t)
(add-to-list 'package-archives '("nongnu" . "https://elpa.nongnu.org/nongnu/"))

(add-to-list 'load-path "~/.emacs.d/custom")

(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name "straight/repos/straight.el/bootstrap.el" user-emacs-directory))
      (bootstrap-version 6))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

(eval-when-compile
  (require 'use-package))
(require 'bind-key)


(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(auto-dim-other-buffers-face ((t (:background "color-234"))))
 '(company-scrollbar-bg ((t (:background "#199919991999"))) t)
 '(company-scrollbar-fg ((t (:background "#0ccc0ccc0ccc"))) t)
 '(company-tooltip ((t (:inherit default :background "#051e051e051e"))))
 '(company-tooltip-common ((t (:inherit font-lock-constant-face))))
 '(company-tooltip-scrollbar-thumb ((t (:background "#0ccc0ccc0ccc"))))
 '(company-tooltip-scrollbar-track ((t (:background "#199919991999"))))
 '(company-tooltip-selection ((t (:inherit font-lock-function-name-face))))
 '(ediff-even-diff-A ((t (:extend t :background "#441133"))))
 '(ediff-even-diff-B ((t (:extend t :background "#114433"))))
 '(ediff-odd-diff-A ((t (:extend t :background "#441133"))))
 '(ediff-odd-diff-B ((t (:extend t :background "#114433"))))
 '(font-lock-function-call-face ((t (:foreground "#F94FA0"))))
 '(font-lock-number-face ((t (:inherit font-lock-constant-face))))
 '(font-lock-variable-use-face ((t (:foreground "color-230"))))
 '(helm-selection ((t (:extend t :background "#400040" :distant-foreground "black"))))
 '(highlight-doxygen-comment ((t (:inherit font-lock-comment-face :background "#000001"))))
 '(menu ((t (:background "black" :foreground "purple" :inverse-video nil :weight bold))))
 '(mode-line-inactive ((t (:foreground "purple"))))
 '(scroll-bar ((t (:background "black" :foreground "purple"))))
 '(tool-bar ((t (:background "black" :foreground "purple" :box (:line-width 1 :style released-button)))))
 '(transient-heading ((t (:foreground "magenta")))))


(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(TeX-command-list
   '(("TeX"
      "%(PDF)%(tex) %(file-line-error) %`%(extraopts) %S%(PDFout)%(mode)%' %t"
      TeX-run-TeX nil (plain-tex-mode texinfo-mode ams-tex-mode) :help
      "Run plain TeX")
     ("LaTeX" "%`%l%(mode)%' %T" TeX-run-TeX nil (latex-mode doctex-mode) :help
      "Run LaTeX")
     ("Makeinfo" "makeinfo %(extraopts) %t" TeX-run-compile nil (texinfo-mode)
      :help "Run Makeinfo with Info output")
     ("Makeinfo HTML" "makeinfo %(extraopts) --html %t" TeX-run-compile nil
      (texinfo-mode) :help "Run Makeinfo with HTML output")
     ("AmSTeX" "amstex %(PDFout) %`%(extraopts) %S%(mode)%' %t" TeX-run-TeX nil
      (ams-tex-mode) :help "Run AMSTeX")
     ("ConTeXt" "%(cntxcom) --once --texutil %(extraopts) %(execopts)%t"
      TeX-run-TeX nil (context-mode) :help "Run ConTeXt once")
     ("ConTeXt Full" "%(cntxcom) %(extraopts) %(execopts)%t" TeX-run-TeX nil
      (context-mode) :help "Run ConTeXt until completion")
     ("BibTeX" "bibtex %s" TeX-run-BibTeX nil
      (plain-tex-mode latex-mode doctex-mode context-mode texinfo-mode
                      ams-tex-mode)
      :help "Run BibTeX")
     ("Biber" "biber %s" TeX-run-Biber nil
      (plain-tex-mode latex-mode doctex-mode texinfo-mode ams-tex-mode) :help
      "Run Biber")
     ("View" "zathura %s.pdf" TeX-run-discard-or-function t t :help "Run Viewer")
     ("Print" "%p" TeX-run-command t t :help "Print the file")
     ("Queue" "%q" TeX-run-background nil t :help "View the printer queue"
      :visible TeX-queue-command)
     ("File" "%(o?)dvips %d -o %f " TeX-run-dvips t
      (plain-tex-mode latex-mode doctex-mode texinfo-mode ams-tex-mode) :help
      "Generate PostScript file")
     ("Dvips" "%(o?)dvips %d -o %f " TeX-run-dvips nil
      (plain-tex-mode latex-mode doctex-mode texinfo-mode ams-tex-mode) :help
      "Convert DVI file to PostScript")
     ("Dvipdfmx" "dvipdfmx %d" TeX-run-dvipdfmx nil
      (plain-tex-mode latex-mode doctex-mode texinfo-mode ams-tex-mode) :help
      "Convert DVI file to PDF with dvipdfmx")
     ("Ps2pdf" "ps2pdf %f" TeX-run-ps2pdf nil
      (plain-tex-mode latex-mode doctex-mode texinfo-mode ams-tex-mode) :help
      "Convert PostScript file to PDF")
     ("Glossaries" "makeglossaries %s" TeX-run-command nil
      (plain-tex-mode latex-mode doctex-mode texinfo-mode ams-tex-mode) :help
      "Run makeglossaries to create glossary\12     file")
     ("Index" "makeindex %s" TeX-run-index nil
      (plain-tex-mode latex-mode doctex-mode texinfo-mode ams-tex-mode) :help
      "Run makeindex to create index file")
     ("upMendex" "upmendex %s" TeX-run-index t
      (plain-tex-mode latex-mode doctex-mode texinfo-mode ams-tex-mode) :help
      "Run upmendex to create index file")
     ("Xindy" "texindy %s" TeX-run-command nil
      (plain-tex-mode latex-mode doctex-mode texinfo-mode ams-tex-mode) :help
      "Run xindy to create index file")
     ("Check" "lacheck %s" TeX-run-compile nil (latex-mode) :help
      "Check LaTeX file for correctness")
     ("ChkTeX" "chktex -v6 %s" TeX-run-compile nil (latex-mode) :help
      "Check LaTeX file for common mistakes")
     ("Spell" "(TeX-ispell-document \"\")" TeX-run-function nil t :help
      "Spell-check the document")
     ("Clean" "TeX-clean" TeX-run-function nil t :help
      "Delete generated intermediate files")
     ("Clean All" "(TeX-clean t)" TeX-run-function nil t :help
      "Delete generated intermediate and output files")
     ("Other" "" TeX-run-command t t :help "Run an arbitrary command")))
 '(ac-trigger-key "TAB")
 '(ansi-color-faces-vector
   [default default default italic underline success warning error])
 '(ansi-color-names-vector
   ["black" "#d55e00" "#009e73" "#f8ec59" "#0072b2" "#cc79a7" "#56b4e9" "white"])
 '(auto-dim-other-buffers-mode t)
 '(auto-revert-verbose nil)
 '(aw-scope 'frame)
 '(comment-tags-case-sensitive nil)
 '(comment-tags-keyword-faces
   '(("TODO" :inherit warning :weight bold) ("FIXME" :inherit error :weight bold)
     ("BUG" :inherit error :weight bold) ("HACK" :inherit warning)
     ("KLUDGE" :inherit warning) ("XXX" :inherit underline :weight bold)
     ("INFO" :inherit underline :weight bold)
     ("DONE" :inherit success :weight bold)))
 '(comment-tags-keywords
   '("TODO(" "FIXME" "BUG" "HACK" "KLUDGE" "XXX" "INFO" "DONE"))
 '(comment-tags-require-colon nil)
 '(company-quickhelp-color-background "dark slate gray")
 '(company-quickhelp-color-foreground "red")
 '(compilation-auto-jump-to-first-error nil)
 '(compilation-scroll-output 'first-error)
 '(compilation-window-height nil)
 '(custom-enabled-themes '(cherry-blossom))
 '(custom-safe-themes
   '("2aa073a18b2ba860d24d2cd857bcce34d7107b6967099be646d9c95f53ef3643"
     "3a78cae35163bb71df460ebcfdebf811fd7bc74eaa15428c7e0bccfd4f858d30"
     "05d1b0f079a493d98d02444fafc8d85ba5815b1e1d731a80291f063fd72ee0a9"
     "ed59de13726153ba335bdb185f0f8b7b2da9d6ba726adc4399fa20a4f02c105a"
     "00ad3526752f870b5b1caca6fbfdcc29a8ab3bc2e52999684bf8e95f45565625"
     "2106fe0269ee4446f9f82087342876763845a3210c4a4fa433978bd3e496dd50"
     "0ee90236ac5082a3fe29b65bd89465c31ca4c33c4565f0c89af5574b92dc6104" default))
 '(doc-view-continuous t)
 '(eshell-hist-ignoredups t)
 '(eshell-history-size 100000)
 '(eshell-load-hook
   '(eat-eshell-mode (lambda nil (setq show-trailing-whitespace nil))))
 '(eshell-visual-commands
   '("vi" "vim" "screen" "tmux" "top" "htop" "less" "more" "lynx" "links" "ncftp"
     "mutt" "pine" "tin" "trn" "elm" "./bw"))
 '(exec-path
   '("/home/csherk/bin" "/home/csherk/.local/bin" "/home/csherk/bin"
     "/home/csherk/.local/bin" "/sbin" "/bin" "/usr/bin" "/usr/local/bin"
     "/home/atl/arc/arcanist/bin" "/usr/lib/emacs/27.1/x86_64-linux-gnu"
     "/opt/hrt-salt/bin"))
 '(fill-column 80)
 '(flycheck-keymap-prefix "\3f")
 '(flyspell-auto-correct-binding [ignore])
 '(gdb-many-windows t)
 '(helm-buffer-max-length 50)
 '(helm-completion-style 'helm)
 '(helm-full-frame nil)
 '(helm-locate-command "locate %s -e -A --regex %s")
 '(helm-locate-fuzzy-match t)
 '(helm-locate-fuzzy-sort-fn t)
 '(helm-rg-default-directory 'git-root)
 '(helm-rg-ripgrep-executable "/bin/rg")
 '(helm-show-completion-display-function 'helm-show-completion-default-display-function)
 '(indent-tabs-mode nil)
 '(inhibit-startup-screen t)
 '(ispell-dictionary nil)
 '(lsp-before-save-edits t)
 '(lsp-clangd-binary-path "/usr/local/hrt-localcoding/bin/clangd")
 '(lsp-clients-clangd-args '("--header-insertion-decorators=0"))
 '(lsp-keymap-prefix "C-c j")
 '(lsp-latex-forward-search-args '("--synctex-forward" "%l:1:%f" "%p"))
 '(lsp-latex-forward-search-executable "zathura")
 '(lsp-ui-sideline-update-mode 'point)
 '(magit-diff-refine-hunk 'all)
 '(magit-log-color-graph-limit 256)
 '(magit-log-margin '(t "%Y-%m-%d %H:%M " magit-log-margin-width t 18))
 '(magit-log-show-signatures-limit 256)
 '(magit-section-initial-visibility-alist '((stashes . hide)))
 '(magit-status-headers-hook
   '(magit-insert-error-header magit-insert-diff-filter-header
                               magit-insert-head-branch-header
                               magit-insert-upstream-branch-header))
 '(magit-status-sections-hook
   '(magit-insert-status-headers magit-insert-merge-log
                                 magit-insert-rebase-sequence
                                 magit-insert-am-sequence
                                 magit-insert-sequencer-sequence
                                 magit-insert-bisect-output
                                 magit-insert-bisect-rest
                                 magit-insert-bisect-log
                                 magit-insert-untracked-files
                                 magit-insert-unstaged-changes
                                 magit-insert-staged-changes
                                 magit-insert-stashes
                                 magit-insert-unpushed-to-pushremote
                                 magit-insert-unpushed-to-upstream-or-recent
                                 hrt-insert-release-cadence))
 '(magit-status-show-hashes-in-headers nil)
 '(package-selected-packages
   '(highlight-doxygen fira-code-mode clang-format rainbow-delimiters z3-mode
                       flycheck-rust company-quickhelp fzf latex-extra circe
                       lsp-latex ace-jump-mode selectric-mode
                       cherry-blossom-theme lsp-jedi esup sly lsp-mode toml-mode
                       rust-playground lsp-ui flycheck csv-mode nyan-mode
                       which-key try use-package impatient-mode ##
                       modern-cpp-font-lock magit srcery-theme auto-complete))
 '(python-interpreter "/abin/runpy")
 '(python-interpreter-args "-i")
 '(python-shell-interpreter "/abin/runpy")
 '(python-shell-interpreter-args "-i")
 '(rainbow-delimiters-max-face-count 7)
 '(recentf-max-menu-items 100)
 '(rustic-compile-display-method 'ignore)
 '(send-mail-function 'mailclient-send-it)
 '(shift-select-mode nil)
 '(show-trailing-whitespace t)
 '(split-height-threshold nil)
 '(treesit-font-lock-level 4)
 '(vc-git-show-stash 4)
 '(wgrep-too-many-file-length 100))
;; (if (not (display-graphic-p))
;;     (set-face-background 'default "undefined"))



;; (use-package company
;;   :ensure t
;;   :custom
;;   (company-quickhelp-delay 0)
;;   (company-tooltip-align-annotations t)
;;   :init
;;   (add-hook 'after-init-hook 'global-company-mode)
;;   :config (company-quickhelp-mode 1)
;;   :bind ("<C-tab>" . company-complete))


(use-package helm
  :straight t)

(use-package helm-rg
  :ensure t
  :bind ("C-c r" . helm-rg))

(use-package helm-lsp :ensure t)

;; (use-package company-quickhelp
;;   :ensure t
;;   :bind (:map company-active-map
;; 	      ("M-h" . company-quickhelp-manual-begin)))


(use-package flycheck
  :ensure t
  :init
  (global-flycheck-mode t))


;(add-hook 'after-make-frame-functions 'on-frame-open)
;(add-hook 'after-init-hook #'global-flycheck-mode)
;(add-hook 'after-init-hook #'flyspell-mode)
(add-hook 'prog-mode-hook 'global-display-line-numbers-mode)

;;some info for sunrise/sunset
(defvar calendar-latitude 42.444)
(defvar calendar-longitude -76.5019)
(defvar calendar-location-name "Ithaca, NY")


(require 'package)

(package-initialize)
(when (memq window-system '(mac ns x))
  (exec-path-from-shell-initialize))
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(use-package try :ensure t)
(use-package which-key :ensure t :config (which-key-mode))
;(ac-set-trigger-key "TAB")
;; (recentf-mode 1)
;; (setq recentf-max-menu-items 100)
;; (setq recentf-max-saved-items 100)
;; (global-set-key "\C-x\ \C-r" 'recentf-open-files)
(use-package recentf
      :bind ("C-x C-r" . helm-recentf)
      :config
      (setq recentf-max-menu-items 15
            recentf-max-saved-items 100)
      :hook (after-init . recentf-mode))

;(setq display-line-numbers-type 'relative)
(setq column-number-mode t)
(setq size-indication-mode t)
(setq read-quoted-char-radix 10)
;; (require 'direx)
;; (global-set-key (kbd "C-x C-j") 'direx:jump-to-directory)


;(setq-default auto-fill-function 'do-auto-fill)


;; sly mode
;; (add-to-list 'load-path "~/.emacs.d/sly")
;; (require 'sly-autoloads)


;(add-hook 'after-init-hook 'global-company-mode)

;; (use-package auto-complete
;;   :ensure t
;;   :init
;;   (progn
;;     (ac-config-default)))
;; ;    (global-auto-complete-mode t)))

(add-to-list 'major-mode-remap-alist '(c-mode . c-ts-mode))
(add-to-list 'major-mode-remap-alist '(c++-mode . c++-ts-mode))
(add-to-list 'major-mode-remap-alist
             '(c-or-c++-mode . c-or-c++-ts-mode))


(defun auto-format-buffer ()
  "Format the current buffer if it is C++."
  (when (eq major-mode 'c++-ts-mode)
    (lsp-format-buffer)))

(add-hook 'before-save-hook 'auto-format-buffer)

(add-to-list 'auto-mode-alist '("\\.h\\'" . c++-ts-mode))

(use-package c++-mode
  :ensure nil
  :hook
  (c++-mode . flycheck-mode)
  (c++-mode . modern-c++-font-lock-mode)
  (c++-mode . rainbow-delimiters-mode)
  (c++-mode . (lambda () (unbind-key "C-c C-c" c++-mode-map)))
;;   (c++-mode . (lambda () (when (window-system) (fira-code-mode))))
  (c++-mode . (lambda () (highlight-doxygen-mode)))
  :init
  (setq flycheck-gcc-language-standard "c++20"))

(add-hook 'c++-ts-mode-hook 'lsp)
(add-hook 'c++-ts-mode-hook 'rainbow-delimiters-mode)
(add-hook 'c++-ts-mode-hook 'highlight-doxygen-mode)
(add-hook 'c++-ts-mode-hook 'yas-minor-mode)

(add-hook 'emacs-lisp-mode 'rainbow-delimiters-mode)

(add-hook 'python-mode-hook 'lsp)

(use-package magit :ensure t
  :hook (git-commit-mode . (lambda () (setq fill-column 72))))

(use-package flyspell :ensure t
  :hook (text-mode-hook . flyspell-mode)
  :bind ("C-c 4 n" . flyspell-goto-next-error))


(add-hook 'find-file-hook 'pdl-hook)
(add-hook 'text-mode-hook 'auto-fill-mode)

(defun pdl-hook ()
  "Startup hook for pdl files."
  (when (string= (file-name-extension buffer-file-name) "pdl")
    (setq comment-start "//")))

(defun markdown-html (buffer)
  "Renders (BUFFER) from markdown to HTML."
  (princ (with-current-buffer buffer
    (format "<!DOCTYPE html><html><title>Impatient Markdown %s</title><xmp theme=\"united\" style=\"display:none;\"> %s  </xmp><script src=\"http://strapdownjs.com/v/0.2/strapdown.js\"></script></html>" (if (buffer-modified-p) "UNSAVED" "") (buffer-substring-no-properties (point-min) (point-max))))
  (current-buffer)))

(defun markdown-server ()
  "Start localhost:8080/imp which will have a rendered markdown of the current buffer."
  (interactive)
  (httpd-start)
  (impatient-mode)
  (imp-set-user-filter 'markdown-html))

;; (use-package bison-mode
;;   :ensure nil
;;   :defer t
;;   :load-path "~/.emacs.d/bison-mode/"
;;   :init (load "bison-mode.el"))

;; (add-to-list 'load-path "~/.emacs.d/bison-mode/")
;; (load "bison-mode.el")


;(add-hook 'lisp-mode-hook 'prettify-symbols-mode)
(add-hook 'lisp-mode-hook (lambda () (progn
				       (prettify-symbols-mode t)
                                       (rainbow-delimiters-mode t)
				       (auto-fill-mode -1))))
				       ;(company-mode t)
				       ;(define-key lisp-mode-map (kbd "<C-tab>") 'company-complete))))



  ;; Replace "sbcl" with the path to your implementation
(setq-default inferior-lisp-program "sbcl")

(setq-default TeX-parse-self t)
(setq-default TeX-auto-save t)

(use-package lsp-mode
  :ensure
  :commands lsp
  :config
  (setq-default lsp-prefer-flymake nil)
  :custom
  ;; what to use when checking on-save. "check" is default, I prefer clippy
  (lsp-rust-analyzer-cargo-watch-command "clippy")
  (lsp-eldoc-render-all t)
  (lsp-idle-delay 0.6)
  ;; This controls the overlays that display type and other hints inline. Enable
  ;; / disable as you prefer. Well require a `lsp-workspace-restart' to have an
  ;; effect on open projects.
  (lsp-rust-analyzer-server-display-inlay-hints t)
  (lsp-rust-analyzer-display-lifetime-elision-hints-enable "skip_trivial")
  (lsp-rust-analyzer-display-chaining-hints t)
  (lsp-rust-analyzer-display-lifetime-elision-hints-use-parameter-names nil)
  (lsp-rust-analyzer-display-closure-return-type-hints t)
  (lsp-rust-analyzer-display-parameter-hints nil)
  (lsp-rust-analyzer-display-reborrow-hints nil)
  :init (add-hook 'lsp-mode-hook 'lsp-ui-mode))



(use-package lsp-ui
  :after lsp-mode
  :ensure
  :commands lsp-ui-mode
  :custom
  (lsp-ui-peek-always-show t)
  (lsp-ui-sideline-show-hover nil)
  (lsp-ui-doc-show-with-cursor nil)
  (lsp-ui-doc-enable t))


(require 'xref)

(windmove-default-keybindings)

(use-package iedit
  :ensure t
  :bind
  ("C-c i i" . iedit-mode)
  ("C-c i '" . iedit-show/hide-context-lines))

(define-key global-map (kbd "C-c g") 'ace-jump-mode)

(require 'iedit)
(define-key global-map (kbd "C-c i i") 'iedit-mode)

(use-package fzf
  :ensure)

(define-key global-map (kbd "C-c C-f") 'fzf-find-file-in-dir)
(global-set-key (kbd "C-x c f") 'fzf-git-files)

(add-hook 'c++-ts-mode-hook
	  (lambda () (local-set-key (kbd "C-c h") 'ff-find-other-file)))

(add-hook 'LaTeX-mode-hook
	  (lambda ()
	    (progn
	      (lsp)
	      (latex-extra-mode)
	      (prettify-symbols-mode)
	      (local-set-key (kbd "C-c C-c") 'lsp-latex-build)
	      (local-set-key (kbd "C-c s") 'lsp-latex-forward-search))))

;; (defun close-compile-window (buffer string)
;;   "Close compilation window.  Should be on other frame."
;;   (mapc (lambda (win) (when (string-equal (buffer-name (window-buffer win))
;; 					  "*compilation*")
;; 			(delete-window win)))
;; 			(window-list)))
;; this is broken
; (add-hook 'compilation-start-hook 'close-compile-window)
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

(condition-case nil
    (require 'use-package)
  (file-error
   (require 'package)
   (add-to-list 'package-archives '("melpa" . "http://melpa.org/packages/"))
   (package-initialize)
   (package-refresh-contents)
   (package-install 'use-package)
   (setq use-package-always-ensure t)
   (require 'use-package)))

;(use-package lsp-mode :hook ((lsp-mode . lsp-enable-which-key-integration)))
(use-package hydra :ensure t)
(use-package company)
;(use-package which-key :config (which-key-mode))

(put 'upcase-region 'disabled nil)

(global-set-key (kbd "C-c j a") 'auto-fill-mode)
(put 'downcase-region 'disabled nil)

(setq shell-file-name "zsh")
(setq shell-command-switch "-c")

(defun ask-before-closing ()
  "Close only if y was pressed."
  (interactive)
  (if (y-or-n-p (format "Are you sure you want to close this frame? "))
      (delete-frame)
    (message "Cancelled frame close")))

(helm-mode)
(define-key global-map [remap find-file] #'helm-find-files)
(define-key global-map [remap execute-extended-command] #'helm-M-x)
(define-key global-map [remap switch-to-buffer] #'helm-mini)
(global-set-key (kbd "M-y") 'helm-show-kill-ring)
(global-set-key (kbd "C-c f f") 'helm-lsp-code-actions)

(add-to-list 'display-buffer-alist
             '("\\`\\*helm"
               (display-buffer-in-side-window)
               (window-height . 0.4)))

(setq-default helm-display-function #'display-buffer)


(when (daemonp)
  (global-set-key (kbd "C-x C-c") 'ask-before-closing))

(global-set-key (kbd "C-x k") 'kill-current-buffer)

(add-hook 'eshell-mode-hook
          (lambda ()
            (setq show-trailing-whitespace nil)
            (display-line-numbers-mode nil)))

;; (use-package clipetty
;;   :ensure t
;;   :bind ("M-w" . clipetty-kill-ring-save))
(defun save-to-clip ()
  "Save region to clipboard via cursed hacks."
  (interactive)
  (write-region (region-beginning) (region-end) "~/.clipcontents")
  (kill-ring-save (region-beginning) (region-end)))

(global-set-key (kbd "M-W")  'save-to-clip)

(use-package workgroups2
  :ensure t)

(setq-default eshell-save-history-on-exit nil)

(defun eshell-append-history ()
  "Call `eshell-write-history' with the `append' parameter set to T."
  (when eshell-history-ring
    (let ((newest-cmd-ring (make-ring 1)))
      (ring-insert newest-cmd-ring (car (ring-elements eshell-history-ring)))
      (let ((eshell-history-ring newest-cmd-ring))
        (eshell-write-history eshell-history-file-name t)))))

;; (defun eshell-dir-in-modeline ()
;;   "Show working directory in eshell modeline."
;;   (setq mode-line-misc-info (eshe

(add-hook 'eshell-pre-command-hook #'eshell-append-history)
(add-hook 'eshell-mode-hook (lambda () (setq eshell-exit-hook nil)))
(defun init-helm-eshell ()
  "Initialize helm completions for eshell."
  (eshell-cmpl-initialize)
  (define-key eshell-mode-map [remap eshell-pcomplete] 'helm-esh-pcomplete)
  (define-key eshell-mode-map [remap eshell-next-matching-input] 'helm-eshell-prompts-all)
  (define-key eshell-mode-map [remap eshell-previous-matching-input] 'helm-eshell-history))
(add-hook 'eshell-mode-hook 'init-helm-eshell)

(use-package eat
  :ensure t)

(use-package lolcat
  :ensure t)

(put 'list-timers 'disabled nil)


;; (load "~/.emacs.d/tla-tools/tla-tools.el")
;; (load "~/.emacs.d/tla-tools/tla-pcal-mode.el")

(defun toggle-maximize-buffer () "Maximize buffer."
  (interactive)
  (if (= 1 (length (window-list)))
      (jump-to-register '_)
    (progn
      (window-configuration-to-register '_)
      (delete-other-windows))))

(bind-key (kbd "C-c f o") 'toggle-maximize-buffer)

(defun fill-region-string (from to)
  "Fill region for multiline cpp strings on FROM - TO."
  (interactive "r")
  (let ((buf (current-buffer)))
    (replace-region-contents
     from to
     (lambda ()
       (progn
         (delete-whitespace-rectangle (point-min) (point-max))
         (goto-char (point-min))
         (while (search-forward "\n" nil t) (replace-match "" nil t))
         (goto-char (point-min))
         (while (search-forward "\"\"" nil t) (replace-match "" nil t))
         (buffer-string))))))

(defun eshell-siginfo-process ()
  "Send SIGINFO to current process in buffer."
  (interactive)
  (mapc
   (lambda (proc)
     (when (eq (process-buffer proc)
               (current-buffer))
       (signal-process proc 63)))
   (process-list)))

(bind-key (kbd "C-c c i") 'eshell-siginfo-process)

(defun split-4-horizontally-evenly ()
  "Splits window into four even parts."
  (interactive)
  (command-execute 'delete-other-windows)
  (dotimes (_ 3)
    (command-execute 'split-window-horizontally))
  (command-execute 'balance-windows))

(bind-key (kbd "C-x $") 'split-4-horizontally-evenly)

(require 'ffap)

(defun find-file-at-point-other-window ()
  "Self explanatory."
  (interactive)
  (find-file-other-window (ffap-file-at-point)))

(bind-key (kbd "C-x f") 'find-file-at-point-other-window)

(use-package csv-mode :ensure t)

(use-package deadgrep :ensure t)
(use-package wgrep-deadgrep :ensure t)
(use-package wgrep :ensure t)

(define-minor-mode sticky-buffer-mode
  "Stickies the buffer."
  :init-value "sticky"
  (set-window-dedicated-p (selected-window) sticky-buffer-mode))


(defun my-delete-word (arg)
  "Delete characters forward until encountering the end of a word.
With ARG, do this that many times.
This command does not push text to `kill-ring'."
  (interactive "p")
  (delete-region
   (point)
   (progn
     (forward-word arg)
     (point))))

(defun my-backward-delete-word (arg)
  "Delete characters backward until encountering the beginning of a word.
With ARG, do this that many times.
This command does not push text to `kill-ring'."
  (interactive "p")
  (my-delete-word (- arg)))


(keymap-set global-map "<remap> <backward-kill-word>" 'my-backward-delete-word)
(keymap-set global-map "<remap> <kill-word>" 'my-delete-word)

(global-set-key (kbd "M-o") 'ace-window)

(require 'vc-annotate)
(keymap-set vc-annotate-mode-map "m" 'magit-visit-ref)

(require 'hrt-init)

(use-package crontab-mode :ensure t)

(setq x-alt-keysym 'meta)

;; (add-to-list 'load-path "~/.emacs.d/egerrit")

;; (use-package egerrit
;;   :commands egerrit-dashboard
;;   :custom
;;   ((egerrit-request-url "gerrit-staging.hudson-trading.com")
;;    (egerrit-user-name "csherk")
;;    (egerrit-authenticate "nil")))

(add-to-list 'load-path "/home/csherk/hrt-emacs-lisp/magit-gerrit/")


(use-package magit-gerrit
  :custom ((magit-gerrit-port 20202)))


;; (add-to-list 'load-path "/home/csherk/csherk-maintained/git-review/")
;; (add-to-list 'load-path "/home/csherk/csherk-maintained/sage/")

(use-package ediff
  :custom ((ediff-split-window-function 'split-window-horizontally)
           (ediff-window-setup-function 'ediff-setup-windows-plain)))


(setf max-lisp-eval-depth 10000)

(use-package json-navigator :ensure t)


(eshell)
(eshell 1)
(eshell 2)

(defun cleanup-shell-buffers ()
  "Delete any shell buffers that don't have a running process."
  (interactive)
  (let ((to-kill
         (cl-remove-if-not
          (lambda (buf)
            (with-current-buffer buf
              (and (eq major-mode 'shell-command-mode)
                   (null (get-buffer-process buf)))))
          (buffer-list))))
    (mapc #'kill-buffer to-kill)))



(use-package plz :ensure t)



(defun open-eshell-group ()
  (interactive)
  (command-execute 'delete-other-windows)
  (dotimes (_ 2) (command-execute 'split-window-vertically))
  (switch-to-buffer "*eshell*")
  (command-execute 'windmove-down)
  (switch-to-buffer "*eshell*<1>")
  (command-execute 'windmove-down)
  (switch-to-buffer "*eshell*<2>")
  (command-execute 'balance-windows)
  (command-execute 'split-window-vertically)
  (command-execute 'windmove-down)
  (switch-to-buffer "csherk-info")
  (command-execute 'shrink-window-if-larger-than-buffer)
  (command-execute 'beginning-of-buffer)
  (command-execute 'split-window-horizontally)
  (command-execute 'windmove-right)
  (switch-to-buffer "*compilation*")
  (dotimes (_ 3) (command-execute 'windmove-up)))


(use-package slack
  :ensure t
  :bind (("C-c S K" . slack-stop)
         ("C-c S c" . slack-select-rooms)
         ("C-c S u" . slack-select-unread-rooms)
         ("C-c S U" . slack-user-select)
         ("C-c S s" . slack-search-from-messages)
         ("C-c S J" . slack-jump-to-browser)
         ("C-c S j" . slack-jump-to-app)
         ("C-c S e" . slack-insert-emoji)
         ("C-c S E" . slack-message-edit)
         ("C-c S r" . slack-message-add-reaction)
         ("C-c S t" . slack-thread-show-or-create)
         ("C-c S g" . slack-message-redisplay)
         ("C-c S G" . slack-conversations-list-update-quick)
         ("C-c S q" . slack-quote-and-reply)
         ("C-c S Q" . slack-quote-and-reply-with-link)
         (:map slack-mode-map
               (("@" . slack-message-embed-mention)
                ("#" . slack-message-embed-channel)))
         (:map slack-thread-message-buffer-mode-map
               (("C-c '" . slack-message-write-another-buffer)
                ("@" . slack-message-embed-mention)
                ("#" . slack-message-embed-channel)))
         (:map slack-message-buffer-mode-map
               (("C-c '" . slack-message-write-another-buffer)))
         (:map slack-message-compose-buffer-mode-map
               (("C-c '" . slack-message-send-from-buffer)))
         )
  :custom
  (slack-extra-subscribed-channels (mapcar 'intern (list "some-channel")))
  :config
  (slack-register-team
     :name "clojurians"
     :token "xoxc-5154465498-5722780883063-8292115084005-499757c0f1ffc09a8266285cb4b2db369c400a654a6b8ea7e8d7e49d4d735a52"
     :cookie "xoxd-KefSD4vQtA97EvFYzF1BFJhCnggvrXE%2BDrIN0bd4HoKPEu8Ad6qAqdSx9%2BEYbRZiyDOW1AR1i6Xq3mX8d%2FzvUTQj1lbTZ8wxCjysUkQ0seAnlqq7QBevvXyrhH0iT3rA0Z9rzwXLWwBbAmjp6arcwnuAlHmiZ%2BY3yWnTik2nAdBoaOpbfGwggzZX23pxmMjoibEHr3XgnXZxqTaViLU2GjP2oRFp; d-s=1738606030; lc=1736896534"
     ;;; "xoxd-sssssssssss-88888888888-hhhhhhhhhhh-jjjjjjjjjj; d-s=888888888888; lc=888888888888"
     :full-and-display-names t
     :default t
     :subscribed-channels nil ;; using slack-extra-subscribed-channels because I can change it dynamically
     ))

(use-package alert
  :commands (alert)
  :init
  (setq alert-default-style 'notifier))

(use-package treemacs :ensure t)

(use-package protobuf-mode :ensure t)

(provide '.emacs)
;;; .emacs ends here
