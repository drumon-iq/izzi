
(defsystem "hmmm-lab"
  :description "A Project all about exploring math visually"
  :version "alpha"
  :author "Arif D. B. R. <arifdbr@gmail.com>"
  :license "GPL 3"
  :depends-on ("sdl2")
  :components ((:file "packages")
               (:file "core" :depends-on ("packages"))))
