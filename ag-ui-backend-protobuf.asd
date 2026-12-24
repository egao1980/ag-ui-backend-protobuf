(defsystem "ag-ui-backend-protobuf"
  :version "0.4.1"
  :description "WKT + official Event oneof protobuf backend for ag-ui-protocol"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ((:version "ag-ui-protocol" "0.6.0")
               "ag-ui-protocol/proto"
               (:version "protobuf-protocol" "0.2.0")
               (:version "protobuf-backend-cl-protobufs" "0.2.0")
               "serdes-protocol")
  :serial t
  :pathname "src"
  :components ((:file "package")
               (:file "backend"))
  :in-order-to ((test-op (test-op "ag-ui-backend-protobuf/tests"))))

(defsystem "ag-ui-backend-protobuf/tests"
  :depends-on ("ag-ui-backend-protobuf" (:version "rove" "0.15.1") (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "backend-test"))
  :perform (test-op (o c)
             (unless (symbol-call :rove :run c)
               (error "tests failed for ~A" (component-name c)))))
