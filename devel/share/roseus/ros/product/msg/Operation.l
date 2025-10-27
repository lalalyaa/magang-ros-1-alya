;; Auto-generated. Do not edit!


(when (boundp 'product::Operation)
  (if (not (find-package "PRODUCT"))
    (make-package "PRODUCT"))
  (shadow 'Operation (find-package "PRODUCT")))
(unless (find-package "PRODUCT::OPERATION")
  (make-package "PRODUCT::OPERATION"))

(in-package "ROS")
;;//! \htmlinclude Operation.msg.html


(defclass product::Operation
  :super ros::object
  :slots (_product_id _name _price _quantity ))

(defmethod product::Operation
  (:init
   (&key
    ((:product_id __product_id) 0)
    ((:name __name) "")
    ((:price __price) 0.0)
    ((:quantity __quantity) 0)
    )
   (send-super :init)
   (setq _product_id (round __product_id))
   (setq _name (string __name))
   (setq _price (float __price))
   (setq _quantity (round __quantity))
   self)
  (:product_id
   (&optional __product_id)
   (if __product_id (setq _product_id __product_id)) _product_id)
  (:name
   (&optional __name)
   (if __name (setq _name __name)) _name)
  (:price
   (&optional __price)
   (if __price (setq _price __price)) _price)
  (:quantity
   (&optional __quantity)
   (if __quantity (setq _quantity __quantity)) _quantity)
  (:serialization-length
   ()
   (+
    ;; int32 _product_id
    4
    ;; string _name
    4 (length _name)
    ;; float64 _price
    8
    ;; int32 _quantity
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _product_id
       (write-long _product_id s)
     ;; string _name
       (write-long (length _name) s) (princ _name s)
     ;; float64 _price
       (sys::poke _price (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; int32 _quantity
       (write-long _quantity s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _product_id
     (setq _product_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; string _name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; float64 _price
     (setq _price (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; int32 _quantity
     (setq _quantity (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get product::Operation :md5sum-) "ec45eab56102014b78899a5edbf66dda")
(setf (get product::Operation :datatype-) "product/Operation")
(setf (get product::Operation :definition-)
      "int32 product_id
string name
float64 price
int32 quantity

")



(provide :product/Operation "ec45eab56102014b78899a5edbf66dda")


