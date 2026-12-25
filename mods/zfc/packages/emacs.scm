(define-module (zfc packages emacs)
  #:use-module (guix packages)
  #:use-module (guix utils)
  #:use-module (guix gexp)
  #:use-module (gnu packages emacs))

(define-public emacs-pgtk/zfc
  (package
    (inherit emacs-pgtk)
    (name "emacs-pgtk-zfc")
    (arguments
     (substitute-keyword-arguments (package-arguments emacs-pgtk)
       ((#:parallel-build? _ #f) #t)
       ((#:tests? _ #t) #f)
       ((#:configure-flags flags #~'())
        (let ((cflags (string-join
                       '("-march=native"
                         "-O3"
                         "-pipe"
                         "-fno-plt"
                         "-fexceptions"
                         "-Wp,-D_FORTIFY_SOURCE=3"
                         "-Wformat"
                         "-Werror=format-security"
                         "-fstack-clash-protection"
                         "-fcf-protection"
                         "-flto=auto")
                       " "))
              (ldflags (string-join
                        '("-Wl,-O1"
                          "-Wl,--sort-common"
                          "-Wl,--as-needed"
                          "-Wl,-z,relro"
                          "-Wl,-z,now"
                          "-Wl,-z,pack-relative-relocs"
                          "-flto=auto")
                        " ")))
          #~(append #$flags
                    (list #$(string-append "CFLAGS=" cflags)
                          #$(string-append "LDFLAGS=" ldflags)
                          "AR=gcc-ar"
                          "RANLIB=gcc-ranlib"
                          "NM=gcc-nm"))))))))
