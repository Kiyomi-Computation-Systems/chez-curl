# Groups: many calls at the same time

**One engine thread runs many requests.** The engine of a session is one
thread, and the engine drives every transfer submitted to it at the same
time. Many requests at the same time therefore need no thread per request.
Start all the requests from your one thread, and wait for them.

At the high level, a request group does this, and `http-parallel` does this
for a list. At the low level, submit many requests to one engine. Then await
their tokens, or take the tokens from a mailbox
([The low level](low-level.md)).

The examples on this page call the test server. Start the test server first,
with `node tests/origin.mjs`. Pass each example the address after `"http":`
in the line that the test server prints, not the address of `raw` or of
`h2c` ([The examples](README.md#the-examples)).

```scheme example=examples/group.sps
    ;; http-parallel: a list of calls, at most two at the same time. The
    ;; responses return in the order of the list, whichever call ends first.
    (write (map http-response-status
                (http-parallel session
                               (list (list 'get (url "/status/200"))
                                     (list 'get (url "/status/201"))
                                     (list 'get (url "/status/404")))
                               'limit 2)))
    (newline)
    ;; A group: go starts a call and returns its pending immediately.
    ;; http-await returns the response of the pending.
    (call-with-request-group session
      (lambda (go)
        (let* ((a (go 'get (url "/status/202")))
               (b (go 'get (url "/status/203"))))
          (write (list (http-response-status (http-await a))
                       (http-response-status (http-await b))))
          (newline))))))
```

```text output=examples/expected/group.out
(200 201 404)
(202 203)
```

## A request group

`(call-with-request-group SESSION KEY VALUE ... PROC)` calls PROC with `go`,
on your thread.

- **`(go METHOD URL KEY VALUE ...)`** starts a call, with the arguments that
  `http-request` accepts, and returns the pending of the call immediately.
  The method, keys and URL are checked first. A refusal is raised from `go`,
  and starts nothing.
- **`http-await`** returns the response of a pending, or raises the failure
  of the pending. Every `http-await` of one pending has the same result.
  **`http-pending-done?`** advances the group one step, and returns whether
  the call has ended. **`http-pending-cancel`** ends the call as cancelled.
- **While your thread waits for any call, your thread drives every call.**
  The redirect or retry of one call therefore continues while you await
  another call.
- **`limit`** caps how many calls run at the same time. The other calls wait
  in a queue, first in, first out. The clock of each call starts at its `go`.
  If a bound passes while the call waits in the queue, the call fails with
  `&http-timeout`. A call keeps its slot through every redirect, retry and
  wait.
- **The group waits for every call before it returns,** and then raises the
  first failure that you did not await. A call that you cancelled raises
  nothing.
- **If PROC escapes,** the group cancels every call, waits for each transfer
  to end, and then lets the escape continue. A stalled name lookup can delay
  that wait on some libcurl versions
  ([What varies](libcurl-versions.md#engines-and-groups)). A second Ctrl-C
  during the wait abandons the wait, and leaves those transfers running.
- **Only the thread that made a group may use the group.** A use on another
  thread raises `&http-group-error` with reason `wrong-thread`. A `go` after
  PROC has returned raises with reason `closed`. An await of a cancelled
  call raises with reason `cancelled`.
- **A group accepts no producer.** `go` refuses a producer with reason
  `stream-in-group`.
- **Inside a Chez engine,** an expiry ends the complete group. After the
  Chez engine is resumed, the awaits of the group raise with reason
  `cancelled`, and a new `go` raises with reason `closed`.
- **No group procedure may run inside a critical section.**

## `http-parallel`

`(http-parallel SESSION SPECS KEY VALUE ...)` runs each spec, `(METHOD URL
KEY VALUE ...)`, in one group. Its only key is `limit`. It returns the
responses in the order of the specs.

- **`http-parallel` checks every call before it sends any call,** with the
  checks of a submit.
- **The failure of the first call that fails is raised** unchanged, after
  every other call is cancelled and its transfer has ended.

## What can still fail after a call starts

After the calls start, each call is separate. The result of a call belongs to
that call only, and `go` never raises it. A submit can still refuse a call
after the checks of the call passed, for these causes:

- a stopped or failed engine;
- a file part that is no longer a regular file, with reason `part-file`;
- the next request of a redirect, or a retry, that is refused as any request
  would be, with reason `prior-knowledge-over-https`,
  `credentials-beside-userinfo` or `proxy-tls-in-tls`
  ([Redirects and retries](redirects-and-retries.md)).
