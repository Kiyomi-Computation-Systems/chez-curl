#!r6rs
(import (rnrs) (http-client))
(define base (cadr (command-line)))
(define (try label url)
  (call-with-http-session
   (lambda (session)
     (let ((r (guard (e (#t (list 'raised (if (message-condition? e) (condition-message e) e))))
                (http-get session url))))
       (write (list label
                    (if (http-response? r)
                        (list (http-response-status r) (http-response-url r) (http-response-history r))
                        r)))
       (newline)))))
(try 'userinfo (string-append "http://alice:s3cretPW@" base "/status/200"))
(try 'userinfo-302 (string-append "http://alice:s3cretPW@" base "/redirect/302?to=/status/200"))
