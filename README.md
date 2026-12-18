# ag-ui-backend-protobuf

AG-UI binary transport. Loading this system registers both codecs; `make-ag-ui-app`
negotiates them honestly:

| Accept | Codec |
|--------|--------|
| `application/vnd.ag-ui.event+proto` | JSON dump → `google.protobuf.Value` (WKT) |
| `application/vnd.ag-ui.event+oneof` | official `@ag-ui/proto` Event oneof |
| otherwise | SSE JSON |

WKT keeps the existing media type. Official oneof uses a distinct type because
the spec's `+proto` name already meant WKT here — do not silently replace it.

HTTP binary is a Clack response function that writes length-prefixed octet
frames (not a princ'd body list).

```lisp
(asdf:load-system "ag-ui-backend-protobuf")
(ag-ui-protocol:serve-ag-ui
 (ag-ui-backend-protobuf:make-protobuf-ag-ui-backend)
 :path "/")
```

Needs ag-ui-protocol 0.6.0: the app refuses a foreign or missing Host / Origin (403),
a non-JSON POST (415) and a big body (413). In-process callers of
`invoke-ag-ui-app` send `host` and `content-type` headers like an HTTP client.

Tracks [cl-stack#187](https://github.com/egao1980/cl-stack/issues/187).

## License

MIT
