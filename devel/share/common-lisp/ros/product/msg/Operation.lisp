; Auto-generated. Do not edit!


(cl:in-package product-msg)


;//! \htmlinclude Operation.msg.html

(cl:defclass <Operation> (roslisp-msg-protocol:ros-message)
  ((product_id
    :reader product_id
    :initarg :product_id
    :type cl:integer
    :initform 0)
   (name
    :reader name
    :initarg :name
    :type cl:string
    :initform "")
   (price
    :reader price
    :initarg :price
    :type cl:float
    :initform 0.0)
   (quantity
    :reader quantity
    :initarg :quantity
    :type cl:integer
    :initform 0))
)

(cl:defclass Operation (<Operation>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Operation>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Operation)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name product-msg:<Operation> is deprecated: use product-msg:Operation instead.")))

(cl:ensure-generic-function 'product_id-val :lambda-list '(m))
(cl:defmethod product_id-val ((m <Operation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader product-msg:product_id-val is deprecated.  Use product-msg:product_id instead.")
  (product_id m))

(cl:ensure-generic-function 'name-val :lambda-list '(m))
(cl:defmethod name-val ((m <Operation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader product-msg:name-val is deprecated.  Use product-msg:name instead.")
  (name m))

(cl:ensure-generic-function 'price-val :lambda-list '(m))
(cl:defmethod price-val ((m <Operation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader product-msg:price-val is deprecated.  Use product-msg:price instead.")
  (price m))

(cl:ensure-generic-function 'quantity-val :lambda-list '(m))
(cl:defmethod quantity-val ((m <Operation>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader product-msg:quantity-val is deprecated.  Use product-msg:quantity instead.")
  (quantity m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Operation>) ostream)
  "Serializes a message object of type '<Operation>"
  (cl:let* ((signed (cl:slot-value msg 'product_id)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'name))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'price))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let* ((signed (cl:slot-value msg 'quantity)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Operation>) istream)
  "Deserializes a message object of type '<Operation>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'product_id) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'price) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'quantity) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Operation>)))
  "Returns string type for a message object of type '<Operation>"
  "product/Operation")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Operation)))
  "Returns string type for a message object of type 'Operation"
  "product/Operation")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Operation>)))
  "Returns md5sum for a message object of type '<Operation>"
  "ec45eab56102014b78899a5edbf66dda")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Operation)))
  "Returns md5sum for a message object of type 'Operation"
  "ec45eab56102014b78899a5edbf66dda")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Operation>)))
  "Returns full string definition for message of type '<Operation>"
  (cl:format cl:nil "int32 product_id~%string name~%float64 price~%int32 quantity~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Operation)))
  "Returns full string definition for message of type 'Operation"
  (cl:format cl:nil "int32 product_id~%string name~%float64 price~%int32 quantity~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Operation>))
  (cl:+ 0
     4
     4 (cl:length (cl:slot-value msg 'name))
     8
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Operation>))
  "Converts a ROS message object to a list"
  (cl:list 'Operation
    (cl:cons ':product_id (product_id msg))
    (cl:cons ':name (name msg))
    (cl:cons ':price (price msg))
    (cl:cons ':quantity (quantity msg))
))
