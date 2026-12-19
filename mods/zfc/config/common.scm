(define-module (zfc config common))

(define-public %root-files-dir
  (let* ((source (or (search-path %load-path "zfc/config/common.scm")
                     (search-path %load-path "zfc/system/art.scm")
                     (error "zfc modules not found on %load-path (did you pass -L mods?)")))
         (root-dir (dirname (canonicalize-path source))))
    ;; config-dir = <repo>/mods/zfc/config ; repo files dir is 3 levels up.
    (string-append root-dir "/../../../")))

(define-public %config-files-dir
  (string-append %root-files-dir "/files"))

(define-public (config-files-path path)
  (string-append %config-files-dir "/" path))

(define-public (root-files-path path)
  (string-append %root-files-dir "/" path))
