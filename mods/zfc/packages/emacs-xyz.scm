(define-module (zfc packages emacs-xyz)
  #:use-module (guix packages)
  #:use-module (guix utils)
  #:use-module (guix gexp)
  #:use-module (guix git-download)
  #:use-module (guix download)
  #:use-module (guix build-system emacs)
  #:use-module ((guix licenses)
                #:prefix license:)
  #:use-module (gnu packages emacs)
  #:use-module (gnu packages emacs-xyz)
  #:use-module (gnu packages pkg-config)
  #:use-module (gnu packages gcc)
  #:use-module (gnu packages pdf))


(define-public emacs-gptel-preset-collection
  (let ((commit "38651c2baf849e930e4f75b121df513989443898")
        (revision "1"))
    (package
      (name "emacs-gptel-preset-collection")
      (version (git-version "0.0.1" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
                (url "https://github.com/karthink/gptel-preset-collection")
                (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "16wpm9arrw18b1j1lbxbvp7p76q4rask829m260bz1yxf55p5a3d"))))
      (build-system emacs-build-system)
      (arguments
       (list #:tests? #f))
      (propagated-inputs (list emacs-gptel))
      (home-page "https://github.com/karthink/gptel-preset-collection")
      (synopsis
       "Presets Collections for gptel.")
      (description
       "A collection of presets for gptel.")
      (license license:gpl3+))))


(define-public emacs-gptel-inline
  (let ((commit "79ec260888e4d1c5280f9b9d26c1b6e372387cb7")
        (revision "2"))
    (package
      (name "emacs-gptel-inline")
      (version (git-version "0.0.1" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
                (url "https://github.com/karthink/gptel-inline")
                (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "1w6rv3x9ahrbi7krnhyqrp302f1wjrgwc782fx3zwcwz7k3mk0cz"))))
      (build-system emacs-build-system)
      (arguments
       (list #:tests? #f))
      (propagated-inputs (list emacs-gptel))
      (home-page "https://github.com/karthink/gpt-inline")
      (synopsis
       "A command to interact with a persistent gptel session from anywhere in Emacs.")
      (description
       "A command to interact with a persistent gptel session from anywhere in Emacs.")
      (license license:gpl3+))))


(define-public emacs-gptel-annotate
  (let ((commit "ec65d175b7a1b83fa6f256f5454b2e5f082b4841")
        (revision "1"))
    (package
      (name "emacs-gptel-annotate")
      (version (git-version "0.0.1" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
                (url "https://github.com/karthink/gptel-annotate")
                (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "1k7x6v1y7fzz8ad5z36qyy6njyw65gzwa7i5hvqcv7r4f36avdfn"))))
      (build-system emacs-build-system)
      (arguments
       (list #:tests? #f))
      (propagated-inputs (list emacs-gptel))
      (home-page "https://github.com/karthink/gpt-inline")
      (synopsis
       "Annotate files and buffers with LLM responses.")
      (description
       "Annotate files and buffers with LLM responses.")
      (license license:gpl3+))))


(define-public emacs-ibuffer-project
  (let ((commit "9002abd9cb4c8753fe4f6c522d9407b4d52e7873")
        (revision "1"))
    (package
      (name "emacs-ibuffer-project")
      (version (git-version "v2.1" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
                (url "https://github.com/muffinmad/emacs-ibuffer-project")
                (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "08164kv60r1mr0y9ha613w321xqnrsmdq9s3vfmjpmz4fm058bv6"))))
      (build-system emacs-build-system)
      (arguments
       (list #:tests? #f))
      (home-page "https://github.com/muffinmad/emacs-ibuffer-project")
      (synopsis
       "Group ibuffer's list by project.")
      (description
       "Group ibuffer's list by project.")
      (license license:unlicense))))

(define-public emacs-material-icons
  (let ((commit "230d44da047083faf3a90dc56ade06430ad49e7e")
        (revision "1"))
    (package
      (name "emacs-material-icons")
      (version (git-version "0.0.1" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
                (url "https://github.com/zHaOdANiuu/material-icons.el")
                (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "11plvjkjhqwlmmm57fy2r9mkam3rzm4q490g14rk3767da19lj0c"))))
      (build-system emacs-build-system)
      (arguments
       (list
        #:tests? #f
        #:include #~(cons "^icons/" %default-include)
        #:phases
        #~(modify-phases %standard-phases
            (add-after 'unpack 'unpack-icons
              (lambda _
                (invoke "tar" "-xzf" "icons.tar.gz")
                #t)))))
      (home-page "https://github.com/zHaOdANiuu/material-icons.el")
      (synopsis "Material icons for Emacs.")
      (description "Material icons for Emacs.")
      (license license:gpl3))))


(define-public emacs-cursory
  (let ((commit "3f381309f461920ce931085045d456db63b13949")
        (revision "1"))
    (package
      (name "emacs-cursory")
      (version (git-version "1.2.0" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
                (url "https://github.com/protesilaos/cursory")
                (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "0177d0p5gnw927ghs20f6dwbh1b49yv11vvn1i8h5j3bmcv3av6p"))))
      (build-system emacs-build-system)
      (arguments
       (list
        #:tests? #f))
      (home-page "https://github.com/protesilaos/cursory")
      (synopsis "Manage Emacs cursor styles using presets.")
      (description "Manage Emacs cursor styles using presets.")
      (license license:unlicense))))


(define-public emacs-repeat-help
  (let ((commit "41dea6fba2edd6ac748d0ca7a6da4058290feede")
        (revision "1"))
    (package
      (name "emacs-repeat-help")
      (version (git-version "0.0.1" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
                (url "https://github.com/karthink/repeat-help")
                (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "1lnwb2z8y9cjah545n27j62a5pdksid0rah2bzws9xi8c7dgavkm"))))
      (build-system emacs-build-system)
      (arguments
       (list
        #:tests? #f))
      (home-page "https://github.com/karthink/repeat-help")
      (synopsis "Key descriptions for Emacs Repeat Mode.")
      (description "Key descriptions for Emacs Repeat Mode.")
      (license license:gpl3))))

(define-public emacs-ready-player
  (let ((commit "e7737e59f9bc70872935a46da67eef919b9141c4")
        (revision "1"))
    (package
      (name "emacs-ready-player")
      (version (git-version "0.33.1" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
                (url "https://github.com/xenodium/ready-player")
                (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "14jlwx8y6fvyhrv9w4w4rmri8xm9xzh27c5bgzg1lgbycyly2zqm"))))
      (build-system emacs-build-system)
      (arguments
       (list
        #:tests? #f))
      (home-page "https://github.com/xenodium/ready-player")
      (synopsis "An Emacs major mode to open media (audio/video) files like any other file (via find-file, dired, etc).")
      (description "An Emacs major mode to open media (audio/video) files like any other file (via find-file, dired, etc).")
      (license license:gpl3))))

(define-public emacs-sol-mode
  (let ((commit "0d66f4ea4a113520e17ed60ddc237395392402e9")
        (revision "1"))
    (package
      (name "emacs-sol-mode")
      (version (git-version "0.0.1" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
                (url "https://github.com/nlordell/sol-mode")
                (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "04s8jh1zskryqsrykqshyp2nrga4f3jx666vp5qkfiay6s6a65df"))))
      (build-system emacs-build-system)
      (arguments
       (list
        #:tests? #f))
      (home-page "https://github.com/nlordell/sol-mode")
      (synopsis "Emacs major mode for editing Solidity code.")
      (description "Emacs major mode for editing Solidity code.")
      (license license:gpl3))))

(define-public emacs-flash
  (let ((commit "db3bfa84866f143a0665d1b5a48c3b30dc7b528f")
        (revision "1"))
    (package
      (name "emacs-flash")
      (version (git-version "0.0.1" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
                (url "https://github.com/Prgebish/flash")
                (commit commit)))
         (file-name (git-file-name name version))
         (sha256
          (base32 "02z4h73018mv5hf6xzwhaamv24abnj2s6lg5daybd0qz9ncvxxrd"))))
      (build-system emacs-build-system)
      (arguments
       (list
        #:tests? #f))
      (home-page "https://github.com/Prgebish/flash")
      (synopsis "Flash-style navigation for Emacs jump to any location with search labels.")
      (description "Flash-style navigation for Emacs jump to any location with search labels.")
      (license license:expat-0))))

(define-public emacs-ef-themes/zfc
  (package
    (inherit emacs-ef-themes)
    (version "2.3.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
              (url "https://github.com/protesilaos/ef-themes")
              (commit version)))
       (sha256
        (base32
         "0pkzvnfgcqn0v2mmyix0ri6qq684f3zd0a48fr3cb5rp7q2l3b3v"))))))

(define-public emacs-shell-maker/zfc
  (package
    (inherit emacs-shell-maker)
    (version "0.98.3")
    (source (origin
              (method git-fetch)
              (uri (git-reference
                     (url "https://github.com/xenodium/shell-maker")
                     (commit (string-append "v" version))))
              (sha256
               (base32
                "067jkanhnqvzgks5vyhkzpj9my0d85cn4x0lpz7d3ysirdi571ri"))))))

(define-public emacs-acp/zfc
  (package
    (inherit emacs-acp)
    (version "0.21.1")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
              (url "https://github.com/xenodium/acp.el")
              (commit (string-append "v" version))))
       (sha256
        (base32 "1nbl960ax20ys5z036qac0xin2h72902r36jlkz64bjsahx4vv72"))))))

(define-public emacs-agent-shell/zfc
  (package
    (inherit emacs-agent-shell)
    (version "1.0.8")
    (arguments
     (substitute-keyword-arguments (package-arguments emacs-agent-shell)
       ((#:tests? _ #f) #f)))
    (propagated-inputs (list emacs-shell-maker/zfc emacs-acp/zfc))
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
              (url "https://github.com/xenodium/agent-shell")
              (commit (string-append "v" version))))
       (sha256
        (base32 "17clpyb83mh9ddlfbci5rz5s3ma0gxfa9vkha0qq3j8zrnl4ay8l"))))))

(define-public emacs-org-agent
  (package
    (name "emacs-org-agent")
    (version "0.3.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
              (url "https://github.com/zhafacai/org-agent")
              (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0bvnkbz90sbzy4853vklzlyi330hzlgqlxxgnccnrm4lpvwimbg2"))))
    (build-system emacs-build-system)
    (propagated-inputs (list emacs-agent-shell/zfc))
    (home-page "https://github.com/zhafacai/org-agent")
    (synopsis "Agent for org entry.")
    (description
     "Hands Org TODO entries to agent-shell.")
    (license license:gpl3+)))
