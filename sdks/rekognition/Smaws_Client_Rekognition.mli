[@@@ocaml.text
"This is the API Reference for {{: https://docs.aws.amazon.com/rekognition/latest/dg/images.html \
 }Amazon Rekognition Image}, {{: \
 https://docs.aws.amazon.com/rekognition/latest/customlabels-dg/what-is.html }Amazon Rekognition \
 Custom Labels}, {{: https://docs.aws.amazon.com/rekognition/latest/dg/video.html }Amazon \
 Rekognition Stored Video}, {{: \
 https://docs.aws.amazon.com/rekognition/latest/dg/streaming-video.html }Amazon Rekognition \
 Streaming Video}. It provides descriptions of actions, data types, common parameters, and common \
 errors.\n\n\
\  {b Amazon Rekognition Image} \n\n\
\ \n\
 {ul {- {{: https://docs.aws.amazon.com/rekognition/latest/APIReference/API_AssociateFaces.html \
 }AssociateFaces}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_CompareFaces.html }CompareFaces}} \
 {- {{: https://docs.aws.amazon.com/rekognition/latest/APIReference/API_CreateCollection.html \
 }CreateCollection}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_CreateUser.html }CreateUser}} {- \
 {{: https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DeleteCollection.html \
 }DeleteCollection}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DeleteFaces.html }DeleteFaces}} \
 {- {{: https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DeleteUser.html \
 }DeleteUser}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DescribeCollection.html \
 }DescribeCollection}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DetectFaces.html }DetectFaces}} \
 {- {{: https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DetectLabels.html \
 }DetectLabels}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DetectModerationLabels.html \
 }DetectModerationLabels}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DetectProtectiveEquipment.html \
 }DetectProtectiveEquipment}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DetectText.html }DetectText}} {- \
 {{: https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DisassociateFaces.html \
 }DisassociateFaces}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_GetCelebrityInfo.html \
 }GetCelebrityInfo}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_GetMediaAnalysisJob.html \
 }GetMediaAnalysisJob}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_IndexFaces.html }IndexFaces}} {- \
 {{: https://docs.aws.amazon.com/rekognition/latest/APIReference/API_ListCollections.html \
 }ListCollections}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_ListMediaAnalysisJob.html \
 }ListMediaAnalysisJob}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_ListFaces.html }ListFaces}} {- \
 {{: https://docs.aws.amazon.com/rekognition/latest/APIReference/API_ListFaces.html }ListUsers}} \
 {- {{: https://docs.aws.amazon.com/rekognition/latest/APIReference/API_RecognizeCelebrities.html \
 }RecognizeCelebrities}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_SearchFaces.html }SearchFaces}} \
 {- {{: https://docs.aws.amazon.com/rekognition/latest/APIReference/API_SearchFacesByImage.html \
 }SearchFacesByImage}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_SearchUsers.html }SearchUsers}} \
 {- {{: https://docs.aws.amazon.com/rekognition/latest/APIReference/API_SearchUsersByImage.html \
 }SearchUsersByImage}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StartMediaAnalysisJob.html \
 }StartMediaAnalysisJob}}}\n\
\  {b Amazon Rekognition Custom Labels} \n\n\
\ \n\
 {ul {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_CopyProjectVersion.html \
 }CopyProjectVersion}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_CreateDataset.html \
 }CreateDataset}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_CreateProject.html \
 }CreateProject}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_CreateProjectVersion.html \
 }CreateProjectVersion}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DeleteDataset.html \
 }DeleteDataset}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DeleteProject.html \
 }DeleteProject}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DeleteProjectPolicy.html \
 }DeleteProjectPolicy}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DeleteProjectVersion.html \
 }DeleteProjectVersion}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DescribeDataset.html \
 }DescribeDataset}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DescribeProjects.html \
 }DescribeProjects}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DescribeProjectVersions.html \
 }DescribeProjectVersions}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DetectCustomLabels.html \
 }DetectCustomLabels}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DistributeDatasetEntries.html \
 }DistributeDatasetEntries}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_ListDatasetEntries.html \
 }ListDatasetEntries}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_ListDatasetLabels.html \
 }ListDatasetLabels}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_ListProjectPolicies.html \
 }ListProjectPolicies}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_PutProjectPolicy.html \
 }PutProjectPolicy}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StartProjectVersion.html \
 }StartProjectVersion}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StopProjectVersion.html \
 }StopProjectVersion}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_UpdateDatasetEntries.html \
 }UpdateDatasetEntries}}}\n\
\  {b Amazon Rekognition Video Stored Video} \n\n\
\ \n\
 {ul {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_GetCelebrityRecognition.html \
 }GetCelebrityRecognition}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_GetContentModeration.html \
 }GetContentModeration}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_GetFaceDetection.html \
 }GetFaceDetection}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_GetFaceSearch.html \
 }GetFaceSearch}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_GetLabelDetection.html \
 }GetLabelDetection}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_GetPersonTracking.html \
 }GetPersonTracking}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_GetSegmentDetection.html \
 }GetSegmentDetection}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_GetTextDetection.html \
 }GetTextDetection}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StartCelebrityRecognition.html \
 }StartCelebrityRecognition}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StartContentModeration.html \
 }StartContentModeration}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StartFaceDetection.html \
 }StartFaceDetection}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StartFaceSearch.html \
 }StartFaceSearch}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StartLabelDetection.html \
 }StartLabelDetection}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StartPersonTracking.html \
 }StartPersonTracking}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StartSegmentDetection.html \
 }StartSegmentDetection}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StartTextDetection.html \
 }StartTextDetection}}}\n\
\  {b Amazon Rekognition Video Streaming Video} \n\n\
\ \n\
 {ul {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_CreateStreamProcessor.html \
 }CreateStreamProcessor}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DeleteStreamProcessor.html \
 }DeleteStreamProcessor}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_DescribeStreamProcessor.html \
 }DescribeStreamProcessor}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_ListStreamProcessors.html \
 }ListStreamProcessors}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StartStreamProcessor.html \
 }StartStreamProcessor}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_StopStreamProcessor.html \
 }StopStreamProcessor}} {- {{: \
 https://docs.aws.amazon.com/rekognition/latest/APIReference/API_UpdateStreamProcessor.html \
 }UpdateStreamProcessor}}}\n\n\
 Rekognition client library built on EIO."]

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

module Json_serializers = Json_serializers
module Json_deserializers = Json_deserializers
