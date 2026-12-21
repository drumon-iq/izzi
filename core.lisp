
(in-package :izzi)

(defun clear-canvas (&key (red 255)
                       (green 255)
                       (blue 255))
  (sdl2:set-render-draw-color *canvas* red green blue)
  (sdl2:render-clear *canvas*))

(defun draw-line (x1 y1 x2 y2
                  &key (red 0)
                     (green 0)
                     (blue 0))
  (sdl2:set-render-draw-color *canvas* red green blue)
  (sdl2:render-draw-line *canvas* x1 y1 x2 y2))

(defun update-canvas ()
  (sdl2:render-present *canvas*))

;Massive ass, ugly ass macro what the fuck
;The usage and behaviour are quite simple:
;Do (izzi:with-canvas-loop
;   (change window settings)
;   (my-main-function))
;This way you can make full use of the slynk/swank capabilities
(defmacro with-canvas-loop ((&key (title "IZZI WINDOW")
                              (window-w 640)
                              (window-h 480))
                            &body body)
  `(sdl2:with-init (:everything)
    (sdl2:with-window (window :title ,title
                              :w ,window-w
                              :h ,window-h)
      (sdl2:with-renderer (renderer window)
        (defparameter *canvas* renderer) ; I am not sure how wrong things will go with this
        (sdl2:with-event-loop (:method :poll)
          (:idle ()
                 (progn ,@body))
          (:quit () t))))))
