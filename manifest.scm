;;; Development toolchain for chez-curl (ADR-0006).
;;;
;;; Enter it with scripts/guix-env, which pins Guix to channels.scm and runs
;;; this manifest in a container with no network. Plain
;;; `guix shell -m manifest.scm` also loads this file, but against whatever
;;; Guix you have pulled.

;; Akku 1.2.0, which the pinned Guix does not have: its akku is 1.1.0. The
;; package is Guix's own with 1.2.0's source, named by its commit, and with
;; curl's programs on akku's PATH: from 1.2.0 Akku runs the `curl` program,
;; where 1.1.0 loaded libcurl (ADR-0043). Drop this once the pinned Guix
;; has 1.2.0 or later.
(use-modules (guix packages) (guix git-download) (guix gexp) (guix utils)
             (gnu packages package-management))

(define akku-1.2.0
  (package
    (inherit akku)
    (version "1.2.0")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://gitlab.com/akkuscm/akku.git")
             ;; The commit the tag v1.2.0 names.
             (commit "4e734dfce6baa4f92ce17a40fb49db9abe58c0fa")))
       (file-name (git-file-name "akku" version))
       (sha256
        (base32 "14psjpjfmmfiz9vyirb6anc0z8p32m71mmp748zvzlxisn5d4ch5"))))
    (arguments
     (substitute-keyword-arguments (package-arguments akku)
       ((#:phases phases)
        `(modify-phases ,phases
           (replace 'wrap-executables
             (lambda* (#:key outputs inputs #:allow-other-keys)
               (wrap-program (string-append (assoc-ref outputs "out")
                                            "/bin/akku")
                 `("PATH" ":" prefix
                   (,(string-append (assoc-ref inputs "curl")
                                    "/bin"))))))))))))

(concatenate-manifests
 (list
  (packages->manifest (list akku-1.2.0))
  (specifications->manifest
 '(;; Threaded Chez, and libcurl bound with no C shim (ADR-0001). "curl"
   ;; brings libcurl.so.4 and its headers (ADR-0003); gcc-toolchain compiles
   ;; the test-time program that checks constants against those headers.
   "chez-scheme" "curl" "gcc-toolchain"
   ;; The test origin, and its TLS material made fresh each run (ADR-0005).
   "node" "openssl"
   ;; The memory gate (ADR-0014).
   "valgrind"
   ;; `make site` renders docs/ through chez-cmark-gfm, which loads this C
   ;; library by the absolute paths scripts/guix-env-enter exports (ADR-0042).
   "cmark-gfm"
   ;; What the Makefile and scripts shell out to; tar and xz unpack the
   ;; archive scripts/fetch-akku-lock holds chez-cmark-gfm's tree to, and
   ;; build the ones tests/fetch-akku-lock.sh makes. The container has
   ;; nothing else.
   "bash" "coreutils" "make" "grep" "sed" "gawk" "findutils" "diffutils"
   ;; `make check-akku` runs akku-1.2.0, above, on a package in a directory,
   ;; so it needs no network (ADR-0043).
   "tar" "xz"))))
