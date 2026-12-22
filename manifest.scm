(use-modules (bluebox packages blue)
             (guix packages)
			 (gnu packages password-utils)
             (gnu packages guile)
			 (gnu packages vim)
			 (gnu packages gnupg))

(define blue/zfc
  (package
    (inherit blue)
    (inputs
     (modify-inputs inputs
       (replace "guile" guile-3.0-latest)))))


(packages->manifest
 (list blue/zfc
	   ;; gnupg
	   sops))
