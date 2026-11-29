[@@@ocaml.text
"Amazon Relational Database Service (Amazon RDS) is a web service that makes it easier to set up, \
 operate, and scale a relational database in the cloud. It provides cost-efficient, resizeable \
 capacity for an industry-standard relational database and manages common database administration \
 tasks, freeing up developers to focus on what makes their applications and businesses unique.\n\n\
\ Amazon RDS gives you access to the capabilities of a MySQL, MariaDB, PostgreSQL, Microsoft SQL \
 Server, Oracle, Db2, or Amazon Aurora database server. These capabilities mean that the code, \
 applications, and tools you already use today with your existing databases work with Amazon RDS \
 without modification. Amazon RDS automatically backs up your database and maintains the database \
 software that powers your DB instance. Amazon RDS is flexible: you can scale your DB instance's \
 compute resources and storage capacity to meet your application's demand. As with all Amazon Web \
 Services, there are no up-front investments, and you pay only for the resources you use.\n\n\
\ This interface reference for Amazon RDS contains documentation for a programming or command line \
 interface you can use to manage Amazon RDS. Amazon RDS is asynchronous, which means that some \
 interfaces might require techniques such as polling or callback functions to determine when a \
 command has been applied. In this reference, the parameter descriptions indicate whether a \
 command is applied immediately, on the next instance reboot, or during the maintenance window. \
 The reference structure is as follows, and we list following some related topics from the user \
 guide.\n\n\
\  {b Amazon RDS API Reference} \n\n\
\ \n\
 {ul {- For the alphabetical list of API actions, see {{: \
 https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_Operations.html }API Actions}.} {- \
 For the alphabetical list of data types, see {{: \
 https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_Types.html }Data Types}.} {- For a \
 list of common query parameters, see {{: \
 https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/CommonParameters.html }Common \
 Parameters}.} {- For descriptions of the error codes, see {{: \
 https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/CommonErrors.html }Common Errors}.}}\n\
\  {b Amazon RDS User Guide} \n\n\
\ \n\
 {ul {- For a summary of the Amazon RDS interfaces, see {{: \
 https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Welcome.html#Welcome.Interfaces }Available \
 RDS Interfaces}.} {- For more information about how to use the Query API, see {{: \
 https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Using_the_Query_API.html }Using the Query \
 API}.}}\n\n\
 RDS client library built on EIO."]

(** {1:types Types} *)

module Types = Types

(** {1:builders Builders} *)

include module type of struct
  include Builders
end

(** {1:operations Operations} *)

include module type of struct
  include Operations
end

(** {1:service Service metadata and endpoint resolution} *)

module Service_metadata = Service_metadata

(** {1:serialization Serialization and Deserialization} *)

module Query_serializers = Query_serializers
module Query_deserializers = Query_deserializers
