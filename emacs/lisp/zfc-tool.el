;;; -*- lexical-binding: t -*-
(use-package emureader
  :bind
  (:map emureader-mode-map
        ("d" . emureader-dark-mode))
  :hook (emureader-mode .
					 (lambda ()
                       (hl-line-mode 0)
                       (set-window-dedicated-p (selected-window) nil)
                       (delete-other-windows))))

(use-package nov
  :config
  (add-to-list 'auto-mode-alist '("\\.epub\\'" . nov-mode)))

(use-package cal-china-x
  :demand t
  :hook
  (ef-themes-post-load . fc/cal-china-x-custom-faces)
  :config
  (defun fc/cal-china-x-custom-faces ()
    "Customize faces using the current Ef theme's palette."
    (ef-themes-with-colors
      (custom-set-faces
       `(holiday ((t (:foreground ,fg-removed :background ,bg-removed))))
       `(cal-china-x-general-holiday-face ((t (:foreground ,green-warmer))))
       `(cal-china-x-important-holiday-face ((t (:foreground ,red-warmer :weight bold)))))))
  (fc/cal-china-x-custom-faces)
  (setq calendar-mark-holidays-flag t)
  (setq calendar-week-start-day 1)
  (setq cal-china-x-important-holidays cal-china-x-chinese-holidays)

  ;; TODO add custom face here.
  (setq fc/holidays
        '((holiday-lunar 10 19 "lcb")
          (holiday-lunar 5 10 "zjy")
          (holiday-lunar 6 21 "ll")
          (holiday-lunar 10 20 "hkk")
          (holiday-lunar 10 22 "ljx")
          (holiday-lunar 8 6 "lsh")))
  
  (setq cal-china-x-general-holidays
        (append
         '((holiday-lunar 1 15 "元宵节")
           (holiday-lunar 7 7 "七夕节")
           (holiday-lunar 7 15 "中元节")
           (holiday-lunar 9 9 "重阳节")
           (holiday-lunar 12 8 "腊八节")
           (holiday-lunar 12 23 "小年")
           (holiday-solar-term "冬至" "冬至"))

         '((holiday-fixed 2 14 "情人节")
           (holiday-fixed 4 1 "愚人节")
           (holiday-float 11 4 4 "感恩节")
           (holiday-fixed 10 31 "万圣节前夜")
           (holiday-fixed 12 24 "平安夜")
           (holiday-fixed 12 25 "圣诞节")
           (holiday-float 5 0 2 "母亲节")
           (holiday-float 6 0 3 "父亲节"))))
  
  (setq calendar-holidays
        (append cal-china-x-important-holidays
                cal-china-x-general-holidays
                fc/holidays)))

(use-package elfeed
  :hook
  (elfeed-show-mode . visual-line-mode)
  :bind
  ("C-c f" . elfeed)
  (:map elfeed-search-mode-map
        ("G" . elfeed-update)))

(use-package elfeed-org
  :config
  (setq rmh-elfeed-org-files
        (list (expand-file-name "secrets/elfeed.org" (getenv "XDG_RUNTIME_DIR"))))
  (elfeed-org))

(use-package elfeed-tube
  :after elfeed
  :demand t
  :config
  (setq elfeed-tube-auto-save-p nil)
  (setq elfeed-tube-auto-fetch-p t)
  (elfeed-tube-setup)

  :bind (:map elfeed-show-mode-map
              ("F" . elfeed-tube-fetch)
              ([remap save-buffer] . elfeed-tube-save)
              :map elfeed-search-mode-map
              ("F" . elfeed-tube-fetch)
              ([remap save-buffer] . elfeed-tube-save))
  ;; :config
  ;; (elfeed-tube-add-feeds '("https://www.youtube.com/@MrBeast"
  ;;                          "https://www.youtube.com/@protesilaos"
  ;;                          "https://www.youtube.com/@abcdw"
  ;;                          "https://www.youtube.com/@karthink"))
  )

(use-package telega
  ;; :bind
  ;; ("C-c t" . telega)
  :commands telega
  :config
  (setq telega-use-tracking-for '(or unmuted mention)
        telega-completing-read-function #'completing-read
        telega-msg-rainbow-title t
        telega-chat-fill-column 75)

  ;; Show notifications in the mode line
  (add-hook 'telega-load-hook #'telega-mode-line-hook)

  ;; Disable chat buffer auto-fill
  (add-hook 'telega-chat-mode-hook #'telega-chat-auto-fill-mode))

(use-package magit
  :config
  (add-hook 'magit-process-find-password-functions 'magit-process-password-auth-source)
  :custom
  (magit-display-buffer-function #'magit-display-buffer-fullframe-status-v1))

(use-package majutsu
  :bind
  ("C-x j" . majutsu)
  :custom
  (majutsu-display-buffer-function #'majutsu-display-buffer-fullcolumn-most-v1)
  :config
  (require 'majutsu-forge)
  (majutsu-forge-mode 1)
  (unless (cl-find 'signature majutsu-log-commit-columns
                           :key (lambda (c) (plist-get c :field)))
            (setopt majutsu-log-commit-columns
                    (let* ((cols majutsu-log-commit-columns)
                           (pos (cl-position-if
                                 (lambda (c) (eq (plist-get c :field) 'bookmarks))
                                 cols)))
                      (append (seq-take cols pos)
                              '((:field signature :module heading :template majutsu-log-template-signature))
                              (seq-drop cols pos))))))

(use-package diff-hl
  :init
  (global-diff-hl-mode)
  :custom
  (diff-hl-draw-borders nil)
  :config
  (diff-hl-flydiff-mode 1)
  (add-hook 'magit-post-refresh-hook 'diff-hl-magit-post-refresh)
  (add-hook 'majutsu-refresh-buffer-hook 'diff-hl-magit-post-refresh)
  (advice-add 'diff-hl-next-hunk :after
			  (defun fc/diff-hl-recenter (&optional _)
				(when (derived-mode-p 'org-mode)
				  (org-show-context 'org-goto))
				(recenter))))

(use-package browse-at-remote)

(use-package forge
  :after magit)

(use-package git-modes)

(use-package rime
  :custom
  (default-input-method "rime"))

(use-package guix
  :bind
  ("C-x i" . guix))

(use-package gt
  :commands (gt-translate)
  :config
  (setq gt-langs '(en zh))
  (setq gt-default-translator
        (gt-translator :engines (gt-stardict-engine
                                 :dir "~/.stardict/dic"
                                 :exact nil)))
  :bind
  ("C-x l" . gt-translate))

(use-package tmr
  :bind
  ("C-c t" . tmr-prefix-map)
  :config
  (tmr-mode-line-mode))

(use-package sops
  ;; BUG this is so laggy
  :init
  ;; (setq sops-before-encrypt-decrypt-hook 'sops-setup-env)
  (global-sops-mode 1))

(use-package yaml-mode
  :mode ("\\.yaml\\'" . yaml-mode))

(use-package blue
  :bind
  ("C-c b" . blue-run-command)
  :config
  ;; use blue binary from current env
  (setq blue-binary "blue")
  :init
  ;; Enable custom filters to handle different escape sequences in compilation
  ;; and comint buffers.
  (blue-prettify-compilation-mode 1))

(use-package herd
  ;; :load-path "~/pore/herd.el"
  :bind
  ("C-c H" . herd))

(use-package ghostel
  :ensure t
  :custom
  (ghostel-shell "fish")
  :hook
  (after-init . ghostel-comint-global-mode)
  (after-init . ghostel-compile-global-mode)
  (ghostel-mode . ghostel-ime-mode)
  :bind (("C-x m" . fc/ghostel)
         :map ghostel-semi-char-mode-map
         ("M-o"  . ace-window)
         ("C-k"  . fc/ghostel-send-C-k-and-kill)
         :map project-prefix-map
         ;; ("m" . ghostel-project)
         ("M" . ghostel-project-list-buffers))
  :config
  (defun fc/ghostel ()
    "Run `ghostel' normally, consult-ghostel with prefix."
    (interactive)
    (if (equal current-prefix-arg '(4))
        (consult-ghostel)
      (call-interactively #'ghostel)))
  
  (defun fc/ghostel-send-C-k-and-kill ()
    "Send `C-k' to ghostel.
Like normal Emacs `C-k'.  Kill to end of line and put content in kill-ring."
    (interactive)
    (kill-ring-save (point) (line-end-position))
    (ghostel-send-key "k" "ctrl"))

  (add-to-list 'ghostel-keymap-exceptions "M-s")
  (add-to-list 'ghostel-keymap-exceptions "M-o")

  (bind-key "M-s" search-map ghostel-semi-char-mode-map)
  (add-to-list 'project-switch-commands '(ghostel-project "Ghostel") t)
  (add-to-list 'project-switch-commands '(ghostel-project-list-buffers "Ghostel buffers") t)
  (add-to-list 'ghostel-eval-cmds '("magit-status-setup-buffer" magit-status-setup-buffer)))

(use-package consult-ghostel
  :after (ghostel consult)
  :demand t
  :bind (:map project-prefix-map
         ("m" . consult-ghostel-project)
         :map ghostel-semi-char-mode-map
         ("C-c h" . consult-ghostel-history)))

(use-package ben
  :bind-keymap
  ("C-c E" . ben-command-map)
  :config
  (setq ben-indicator `(,(substring-no-properties (nerd-icons-faicon "nf-fa-cubes"))
                        " [" (:eval (ben--status)) "]")
        ben-status-frames
        '("⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏"))
  :init
  (add-hook 'after-init-hook #'ben-global-mode 99))

(use-package dwim-shell-command
  :custom
  (dwim-shell-commands-git-clone-dirs '("~/repo" "~/Downloads"))
  :bind (([remap shell-command] . dwim-shell-command)
         :map dired-mode-map
         ([remap dired-do-async-shell-command] . dwim-shell-command)
         ([remap dired-do-shell-command] . dwim-shell-command)
         ([remap dired-smart-shell-command] . dwim-shell-command))
  :config
  (defun dwim-shell-commands-video-convert-to-mp4 ()
    "Convert to any video to mp4"
    (interactive)
    (dwim-shell-command-on-marked-files
     "Convert to video to mp4"
     "ffmpeg -i '<<f>>' -c:v libx264 -c:a aac -movflags +faststart '<<fne>>'.mp4"
     :utils "ffmpeg"))
  (require 'dwim-shell-commands))

(use-package gptel
  :custom
  (gptel-default-mode #'org-mode)
  (gptel-expert-commands t)
  (gptel-track-media t)
  :hook
  (gptel-mode . gptel-highlight-mode)
  (gptel-mode . visual-line-mode)
  (gptel-mode . (lambda ()
                  (setq-local gptel-cache t)))
  :bind
  (("C-c a g" . gptel)
   ("C-c <return>" . gptel-send)
   ("C-c C-<return>" . gptel-menu))
  
  :config
  
  (gptel-make-openai "OpenRouter"
	:host "openrouter.ai"
	:endpoint "/api/v1/chat/completions"
	:key #'gptel-api-key-from-auth-source
	:stream t
	:models '(nvidia/nemotron-3.5-lightning:free
              nvidia/nemotron-3.5-super-vl:free
              dots-studio/dots-3-note-preview:free
              recursive/flint-v1.0:free
              xingchen-agi/xing4.0-29b-a4b:free
			  nvidia/nemotron-3-ultra-550b-a55b:free))

  (gptel-make-openai "Nim"
	:host "integrate.api.nvidia.com"
	:endpoint "/v1/chat/completions"
	:key #'gptel-api-key-from-auth-source
	:stream t
	:models '(nvidia/nemotron-3-ultra-550b-a55b
              nvidia/nemotron-parse-2.0
              moonshotai/kimi-k3
			  z-ai/glm-5.3
			  z-ai/glm-5.3-flash
			  thinkingmachines/inkling))
  
  (gptel-make-openai "SenseNova"
	:host "token.sensenova.cn"
	:endpoint "/v1/chat/completions"
	:key #'gptel-api-key-from-auth-source
	:stream t
	:models '(sensenova-6.8-flash-lite
			  glm-5.2
			  deepseek-v4-flash))

  (gptel-make-gemini "Gemini"
    :key #'gptel-api-key-from-auth-source
    :models '(gemini-4-hydrogen
              gemini-3.8-flash
              gemini-3.5-flash-lite)
    :stream t)

  (gptel-make-openai "Groq"
    :host "api.groq.com"
    :endpoint "/openai/v1/chat/completions"
    :stream t
    :key #'gptel-api-key-from-auth-source
    :models '(whisper-large-v3
              qwen/qwen3.8-27b
              openai/gpt-oss-20b
              openai/gpt-oss-120b))

  (setq gptel-backend (gptel-get-backend "OpenRouter"))
  (setq gptel-model 'inclusionai/ling-3.0-flash-vl:free)
  ;; (setq gptel-backend (gptel-get-backend "SenseNova"))
  ;; (setq gptel-model 'sensenova-6.8-flash-lite)
  )
(use-package org-agent
  ;; :load-path "/home/zfc/pore/org-agent"
  :bind (("C-c a m" . org-agent-menu)
         ("C-c a o" . org-agent-run)
         ("C-c a p" . org-agent-run-at-point)
         ("C-c a v" . org-agent-review)
         ("C-c a k" . org-agent-abort)
         ("C-c a l" . org-agent-log))

  :custom
  ;; Function of no arguments returning the Org files to scan.
  (org-agent-files-function #'org-agenda-files)

  ;; TODO state marking entries to process when org-agent-match is nil.
  (org-agent-todo-keyword "WISH")

  ;; Optional Org match query passed to `org-map-entries', e.g.:
  ;; "+TODO=\"WISH\"+PRIORITY=\"A\"-noagent"
  (org-agent-match nil)

  ;; TODO state set on entries handled automatically.  nil = leave untouched.
  (org-agent-done-keyword "AIDO")

  ;; Agent to use.  nil follows agent-shell-preferred-agent-config.
  (org-agent-agent-config nil)

  ;; Tool permission policy for execution turns.  nil falls through to
  ;; agent-shell's interactive prompt (buffer shown via display-buffer).
  (org-agent-permission-function nil)

  ;; Tool permission policy for planning and chat turns.
  (org-agent-plan-permission-function #'org-agent-deny-tools)

  ;; Display, focus, fullscreen, and mode-line options for the review buffer.
  (org-agent-pop-review t)
  (org-agent-focus-review t)
  (org-agent-review-fullscreen t)
  (org-agent-show-mode-line t)

  ;; Seconds to wait for one agent turn, applied per turn.
  (org-agent-timeout 600)

  ;; Tag added to entries handled automatically; nil disables both.
  (org-agent-processed-tag "agent_done")

  ;; Org drawer holding the generated content.  nil disables write-back.
  (org-agent-result-drawer "ORG_AGENT")

  ;; Called with the Org buffer after an approved write.  nil leaves unsaved.
  (org-agent-save-function nil)

  ;; Called with a message string when a run finishes.  nil stays quiet.
  (org-agent-notify-function #'message)

  ;; Write debug events to *org-agent* without echoing to minibuffer.
  (org-agent-debug nil)

  ;; Seconds after sending before checking the agent kept the prompt.
  (org-agent-response-check-delay 3)

  ;; Start a fresh agent shell for every refinement turn.
  (org-agent-chat-fresh-shell t)

  ;; Working directory for the agent shell.  When nil, per-entry :AGENT_DIR:
  ;; or :DIR: properties are honored automatically even in multi-entry runs.
  (org-agent-working-directory nil))

(use-package gptel-agent
  :config (gptel-agent-update))

(use-package ob-gptel
  :config
  (add-to-list 'org-babel-load-languages '(gptel . t))
  (defun ob-gptel-setup-completions ()
    (add-hook 'completion-at-point-functions
              'ob-gptel-capf nil t))
  :hook (org-mode . ob-gptel-setup-completions))

(use-package gptel-prompts
  :after (gptel)
  :demand t
  :custom
  (gptel-prompts-directory "~/config/prompts")
  :config
  (gptel-prompts-update)
  ;; Ensure prompts are updated if prompt files change
  ;; (gptel-prompts-add-update-watchers)
  )

(use-package gptel-quick
  :custom
  (gptel-quick-backend (gptel-get-backend "Nim"))
  (gptel-quick-model 'nvidia/nemotron-3-ultra-550b-a55b)
  :bind
  (("C-c a q" . gptel-quick)
   :map embark-region-map
   ("?" . gptel-quick)
   :map embark-identifier-map
   ("?" . gptel-quick))
  :config
  (setq gptel-quick-system-message
        (lambda (count)
		  (format "Explain in %d words or fewer in Chinese." count))))

(use-package gptel-preset-collection
  :after gptel)

(use-package gptel-inline
  :bind (("C-c i" . gptel-inline))
  :after gptel)

(use-package gptel-annotate
  :after gptel)

(use-package agent-shell
  :init
  (with-eval-after-load 'agent-shell-buffer-list
    (require 'agent-shell))
  :bind
  ("C-c a s" . agent-shell)
  ("C-c a d" . agent-shell-list-buffers)
  :custom
  ;; (agent-shell-preferred-agent-config '(preselect . opencode))
  (agent-shell-preferred-agent-config '(preselect . codebuddy))
  (agent-shell-qoder-acp-command '("qoderclicn" "--acp"))

  ;; BUG https://github.com/niri-wm/niri/issues/2664
  (agent-shell-screenshot-command '("niri" "msg" "action" "screenshot" "--path"))
  (agent-shell-opencode-default-model-id "opencode/deepseek-v4.1-flash-free")
  :config
  (setopt agent-shell-inhibit-system-sleep nil)
  (setq agent-shell-permission-responder-function
        #'agent-shell-permission-allow-always))

;; (setq epg-pinentry-mode 'loopback) 
(setq epa-file-encrypt-to '("zhafacai@gmail.com"))

(setq auth-sources '("~/.authinfo.gpg")
      user-full-name "zhafacai"
      user-mail-address "zhafacai@gmail.com")

(use-package auth-source-pass
  :config
  (auth-source-pass-enable))

(use-package pass
  :bind
  (("C-c P" . pass)
   :map pass-mode-map
   ("q" . fc/pass-easy-quit))
  :config
  (defun fc/pass-easy-quit ()
    "Quit pass without confirm."
    (interactive)
    (let ((pass-suppress-confirmations t))
      (pass-quit))))

(setq smtpmail-smtp-server "smtp.gmail.com"
      smtpmail-smtp-service 587
      smtpmail-stream-type 'starttls)

(setq message-send-mail-function 'smtpmail-send-it)

(use-package notmuch
  :hook
  (notmuch-hello-mode . notmuch-poll-and-refresh-this-buffer)
  :bind
  ("C-c j" . notmuch)
  :config
  (setq notmuch-identities '("zfc <zhafacai@gmail.com>"))
  (setq notmuch-fcc-dirs nil)
  (setq notmuch-show-logo t
        notmuch-column-control 1.0
        notmuch-hello-auto-refresh t
        notmuch-hello-recent-searches-max 20
        notmuch-hello-thousands-separator ""
        notmuch-hello-sections '(notmuch-hello-insert-saved-searches)
        notmuch-show-all-tags-list t)

  (setq notmuch-search-oldest-first nil)

  (setq notmuch-saved-searches
        `(( :name "📥 inbox"
            :query "tag:inbox"
            :sort-order newest-first
            :key ,(kbd "i"))
          ( :name "📬 all unread (inbox)"
            :query "tag:unread and tag:inbox"
            :sort-order newest-first
            :key ,(kbd "u"))
          ( :name "🐧 unread dev"
            :query "tag:unread and tag:dev"
            :sort-order newest-first
            :key ,(kbd "d"))
          ( :name "💸 unread crypto"
            :query "tag:unread and tag:crypto"
            :sort-order newest-first
            :key ,(kbd "c")))))

(use-package browse-url
  :custom
  (browse-url-browser-function 'eww-browse-url))

(use-package notmuch-indicator
  :config
  (setq notmuch-indicator-args
		'((:terms "tag:unread and tag:inbox" :label "📬" :label-face success)
		  (:terms "tag:unread and tag:dev" :label "🐧" :label-face warning :counter-face inherit)
		  (:terms "tag:unread and tag:crypto" :label "💸" :label-face bold :counter-face error))

		notmuch-indicator-refresh-count (* 60 3)
		notmuch-indicator-hide-empty-counters t
		notmuch-indicator-force-refresh-commands '(notmuch-refresh-this-buffer))

  (notmuch-indicator-mode 1))

(use-package ol-notmuch
  :after (notmuch org))

(use-package ewm
  :bind
  (:map ewm-mode-map
        ("s-h" .	ewm-focus-left)
        ("s-l" .	ewm-focus-right)
        ("s-k" .	ewm-focus-up)
        ("s-j" .	ewm-focus-down)
        ("s-d" .    ewm-launch-app)

        ("s-S-h" .	ewm-frame-left)
        ("s-S-l" .	ewm-frame-right)
        ("s-o" .	ewm-overview-toggle)
        ("s-w" .	ewm-frame-new)
        ("s-q" .	ewm-frame-close)
        
        ("s-S-f" .	ewm-floating-toggle))
  :config
  (add-to-list 'default-frame-alist '(alpha-background . 95))
  (add-to-list 'default-frame-alist '(blur-background . t))

  (setopt ewm-surface-emulate-keys
          '((kill-ring-save . "C-c") (yank . "C-v")
            ("C-n" . "<down>") ("C-p" . "<up>")))

  (add-hook 'ewm-update-app-hook
            (lambda ()
              (when (equal ewm-surface-app "firefox")
                (setq-local ewm-surface-emulate-keys
                            '(("C-s" . "C-f") ("C-w" . "C-x"))))))
  (setopt ewm-input-config
          '((touchpad :natural-scroll t :tap t :dwt t)
            (mouse :accel-profile "flat")
            (trackpoint :accel-speed 0.5)
            (keyboard :repeat-delay 200 :repeat-rate 60
                      :xkb-options "ctrl:nocaps")))
  (setopt ewm-output-config
          '(("DP-5" :width 2560 :height 1440 :scale 1.2 :refresh 144))))

(provide 'zfc-tool)
