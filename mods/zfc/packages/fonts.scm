(define-module (zfc packages fonts)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix build-system font))

(define-public font-lxgw-markergothic
  (package
   (name "font-lxgw-markergothic")
   (version "1.016")
   (source
    (origin
     (method url-fetch)
	 (uri (string-append
		   "https://github.com/lxgw/LxgwMarkerGothic/releases/download/v"
		   version "/LxgwMarkerGothic-v" version ".zip"))
     (sha256
      (base32
       "1yarn9a94hp27xvxqid95kxk6ssrza6nm1lycmnyd1wmq76cwbv6"))))
   (build-system font-build-system)
   (home-page
	"https://github.com/lxgw/LxgwMarkerGothic")
   (synopsis
	"An open-source Chinese font derived from Tanugo.")
   (description
	"An open-source Chinese font derived from Tanugo.")
   (license license:silofl1.1)))
