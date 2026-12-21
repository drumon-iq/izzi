
(defsystem "izzi"
  :description "A abstraction layer for SDL2 and OpenGL"
  :version "alpha"
  :author "Arif D. B. R. <arifdbr@gmail.com>"
  :license "GPL 3"
  :depends-on ("sdl2")
  :components ((:file "packages")
               (:file "core" :depends-on ("packages"))))
