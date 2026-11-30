open Smaws_Lib.Json.SerializeHelpers
open Types

let name_to_yojson = string_to_yojson
let email_to_yojson = string_to_yojson
let repository_name_to_yojson = string_to_yojson

let update_repository_name_input_to_yojson (x : update_repository_name_input) =
  assoc_to_yojson
    [
      ("newName", Some (repository_name_to_yojson x.new_name));
      ("oldName", Some (repository_name_to_yojson x.old_name));
    ]

let message_to_yojson = string_to_yojson
let kms_key_id_to_yojson = string_to_yojson

let update_repository_encryption_key_input_to_yojson (x : update_repository_encryption_key_input) =
  assoc_to_yojson
    [
      ("kmsKeyId", Some (kms_key_id_to_yojson x.kms_key_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let repository_description_to_yojson = string_to_yojson

let update_repository_description_input_to_yojson (x : update_repository_description_input) =
  assoc_to_yojson
    [
      ( "repositoryDescription",
        option_to_yojson repository_description_to_yojson x.repository_description );
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let pull_request_id_to_yojson = string_to_yojson
let title_to_yojson = string_to_yojson
let description_to_yojson = string_to_yojson

let pull_request_status_enum_to_yojson (x : pull_request_status_enum) =
  match x with CLOSED -> `String "CLOSED" | OPEN -> `String "OPEN" | Unknown_value v -> `String v

let arn_to_yojson = string_to_yojson
let reference_name_to_yojson = string_to_yojson
let commit_id_to_yojson = string_to_yojson

let merge_option_type_enum_to_yojson (x : merge_option_type_enum) =
  match x with
  | THREE_WAY_MERGE -> `String "THREE_WAY_MERGE"
  | SQUASH_MERGE -> `String "SQUASH_MERGE"
  | FAST_FORWARD_MERGE -> `String "FAST_FORWARD_MERGE"
  | Unknown_value v -> `String v

let client_request_token_to_yojson = string_to_yojson
let revision_id_to_yojson = string_to_yojson
let approval_rule_name_to_yojson = string_to_yojson
let approval_rule_content_to_yojson = string_to_yojson
let rule_content_sha256_to_yojson = string_to_yojson
let approval_rule_template_name_to_yojson = string_to_yojson

let update_pull_request_title_input_to_yojson (x : update_pull_request_title_input) =
  assoc_to_yojson
    [
      ("title", Some (title_to_yojson x.title));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let update_pull_request_status_input_to_yojson (x : update_pull_request_status_input) =
  assoc_to_yojson
    [
      ("pullRequestStatus", Some (pull_request_status_enum_to_yojson x.pull_request_status));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let update_pull_request_description_input_to_yojson (x : update_pull_request_description_input) =
  assoc_to_yojson
    [
      ("description", Some (description_to_yojson x.description));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let approval_state_to_yojson (x : approval_state) =
  match x with
  | REVOKE -> `String "REVOKE"
  | APPROVE -> `String "APPROVE"
  | Unknown_value v -> `String v

let update_pull_request_approval_state_input_to_yojson
    (x : update_pull_request_approval_state_input) =
  assoc_to_yojson
    [
      ("approvalState", Some (approval_state_to_yojson x.approval_state));
      ("revisionId", Some (revision_id_to_yojson x.revision_id));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let update_pull_request_approval_rule_content_input_to_yojson
    (x : update_pull_request_approval_rule_content_input) =
  assoc_to_yojson
    [
      ("newRuleContent", Some (approval_rule_content_to_yojson x.new_rule_content));
      ( "existingRuleContentSha256",
        option_to_yojson rule_content_sha256_to_yojson x.existing_rule_content_sha256 );
      ("approvalRuleName", Some (approval_rule_name_to_yojson x.approval_rule_name));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let branch_name_to_yojson = string_to_yojson

let update_default_branch_input_to_yojson (x : update_default_branch_input) =
  assoc_to_yojson
    [
      ("defaultBranchName", Some (branch_name_to_yojson x.default_branch_name));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let comment_id_to_yojson = string_to_yojson
let content_to_yojson = string_to_yojson
let reaction_value_to_yojson = string_to_yojson

let update_comment_input_to_yojson (x : update_comment_input) =
  assoc_to_yojson
    [
      ("content", Some (content_to_yojson x.content));
      ("commentId", Some (comment_id_to_yojson x.comment_id));
    ]

let approval_rule_template_description_to_yojson = string_to_yojson
let approval_rule_template_content_to_yojson = string_to_yojson

let update_approval_rule_template_name_input_to_yojson
    (x : update_approval_rule_template_name_input) =
  assoc_to_yojson
    [
      ( "newApprovalRuleTemplateName",
        Some (approval_rule_template_name_to_yojson x.new_approval_rule_template_name) );
      ( "oldApprovalRuleTemplateName",
        Some (approval_rule_template_name_to_yojson x.old_approval_rule_template_name) );
    ]

let update_approval_rule_template_description_input_to_yojson
    (x : update_approval_rule_template_description_input) =
  assoc_to_yojson
    [
      ( "approvalRuleTemplateDescription",
        Some (approval_rule_template_description_to_yojson x.approval_rule_template_description) );
      ( "approvalRuleTemplateName",
        Some (approval_rule_template_name_to_yojson x.approval_rule_template_name) );
    ]

let update_approval_rule_template_content_input_to_yojson
    (x : update_approval_rule_template_content_input) =
  assoc_to_yojson
    [
      ( "existingRuleContentSha256",
        option_to_yojson rule_content_sha256_to_yojson x.existing_rule_content_sha256 );
      ("newRuleContent", Some (approval_rule_template_content_to_yojson x.new_rule_content));
      ( "approvalRuleTemplateName",
        Some (approval_rule_template_name_to_yojson x.approval_rule_template_name) );
    ]

let resource_arn_to_yojson = string_to_yojson
let tag_key_to_yojson = string_to_yojson
let tag_keys_list_to_yojson tree = list_to_yojson tag_key_to_yojson tree

let untag_resource_input_to_yojson (x : untag_resource_input) =
  assoc_to_yojson
    [
      ("tagKeys", Some (tag_keys_list_to_yojson x.tag_keys));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let repository_trigger_name_to_yojson = string_to_yojson
let repository_trigger_custom_data_to_yojson = string_to_yojson
let branch_name_list_to_yojson tree = list_to_yojson branch_name_to_yojson tree

let repository_trigger_event_enum_to_yojson (x : repository_trigger_event_enum) =
  match x with
  | DELETE_REFERENCE -> `String "deleteReference"
  | CREATE_REFERENCE -> `String "createReference"
  | UPDATE_REFERENCE -> `String "updateReference"
  | ALL -> `String "all"
  | Unknown_value v -> `String v

let repository_trigger_event_list_to_yojson tree =
  list_to_yojson repository_trigger_event_enum_to_yojson tree

let repository_trigger_to_yojson (x : repository_trigger) =
  assoc_to_yojson
    [
      ("events", Some (repository_trigger_event_list_to_yojson x.events));
      ("branches", option_to_yojson branch_name_list_to_yojson x.branches);
      ("customData", option_to_yojson repository_trigger_custom_data_to_yojson x.custom_data);
      ("destinationArn", Some (arn_to_yojson x.destination_arn));
      ("name", Some (repository_trigger_name_to_yojson x.name));
    ]

let repository_triggers_list_to_yojson tree = list_to_yojson repository_trigger_to_yojson tree

let test_repository_triggers_input_to_yojson (x : test_repository_triggers_input) =
  assoc_to_yojson
    [
      ("triggers", Some (repository_triggers_list_to_yojson x.triggers));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let target_to_yojson (x : target) =
  assoc_to_yojson
    [
      ("destinationReference", option_to_yojson reference_name_to_yojson x.destination_reference);
      ("sourceReference", Some (reference_name_to_yojson x.source_reference));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let target_list_to_yojson tree = list_to_yojson target_to_yojson tree
let tag_value_to_yojson = string_to_yojson
let tags_map_to_yojson tree = map_to_yojson tag_key_to_yojson tag_value_to_yojson tree

let tag_resource_input_to_yojson (x : tag_resource_input) =
  assoc_to_yojson
    [
      ("tags", Some (tags_map_to_yojson x.tags));
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let object_id_to_yojson = string_to_yojson
let path_to_yojson = string_to_yojson

let file_mode_type_enum_to_yojson (x : file_mode_type_enum) =
  match x with
  | SYMLINK -> `String "SYMLINK"
  | NORMAL -> `String "NORMAL"
  | EXECUTABLE -> `String "EXECUTABLE"
  | Unknown_value v -> `String v

let is_move_to_yojson = bool_to_yojson

let source_file_specifier_to_yojson (x : source_file_specifier) =
  assoc_to_yojson
    [
      ("isMove", option_to_yojson is_move_to_yojson x.is_move);
      ("filePath", Some (path_to_yojson x.file_path));
    ]

let sort_by_enum_to_yojson (x : sort_by_enum) =
  match x with
  | MODIFIED_DATE -> `String "lastModifiedDate"
  | REPOSITORY_NAME -> `String "repositoryName"
  | Unknown_value v -> `String v

let set_file_mode_entry_to_yojson (x : set_file_mode_entry) =
  assoc_to_yojson
    [
      ("fileMode", Some (file_mode_type_enum_to_yojson x.file_mode));
      ("filePath", Some (path_to_yojson x.file_path));
    ]

let set_file_mode_entries_to_yojson tree = list_to_yojson set_file_mode_entry_to_yojson tree
let repository_name_list_to_yojson tree = list_to_yojson repository_name_to_yojson tree

let replacement_type_enum_to_yojson (x : replacement_type_enum) =
  match x with
  | USE_NEW_CONTENT -> `String "USE_NEW_CONTENT"
  | KEEP_DESTINATION -> `String "KEEP_DESTINATION"
  | KEEP_SOURCE -> `String "KEEP_SOURCE"
  | KEEP_BASE -> `String "KEEP_BASE"
  | Unknown_value v -> `String v

let file_content_to_yojson = blob_to_yojson

let replace_content_entry_to_yojson (x : replace_content_entry) =
  assoc_to_yojson
    [
      ("fileMode", option_to_yojson file_mode_type_enum_to_yojson x.file_mode);
      ("content", option_to_yojson file_content_to_yojson x.content);
      ("replacementType", Some (replacement_type_enum_to_yojson x.replacement_type));
      ("filePath", Some (path_to_yojson x.file_path));
    ]

let replace_content_entries_to_yojson tree = list_to_yojson replace_content_entry_to_yojson tree

let relative_file_version_enum_to_yojson (x : relative_file_version_enum) =
  match x with
  | AFTER -> `String "AFTER"
  | BEFORE -> `String "BEFORE"
  | Unknown_value v -> `String v

let put_repository_triggers_input_to_yojson (x : put_repository_triggers_input) =
  assoc_to_yojson
    [
      ("triggers", Some (repository_triggers_list_to_yojson x.triggers));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let put_file_input_to_yojson (x : put_file_input) =
  assoc_to_yojson
    [
      ("email", option_to_yojson email_to_yojson x.email);
      ("name", option_to_yojson name_to_yojson x.name);
      ("commitMessage", option_to_yojson message_to_yojson x.commit_message);
      ("parentCommitId", option_to_yojson commit_id_to_yojson x.parent_commit_id);
      ("fileMode", option_to_yojson file_mode_type_enum_to_yojson x.file_mode);
      ("filePath", Some (path_to_yojson x.file_path));
      ("fileContent", Some (file_content_to_yojson x.file_content));
      ("branchName", Some (branch_name_to_yojson x.branch_name));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let put_file_entry_to_yojson (x : put_file_entry) =
  assoc_to_yojson
    [
      ("sourceFile", option_to_yojson source_file_specifier_to_yojson x.source_file);
      ("fileContent", option_to_yojson file_content_to_yojson x.file_content);
      ("fileMode", option_to_yojson file_mode_type_enum_to_yojson x.file_mode);
      ("filePath", Some (path_to_yojson x.file_path));
    ]

let put_file_entries_to_yojson tree = list_to_yojson put_file_entry_to_yojson tree

let put_comment_reaction_input_to_yojson (x : put_comment_reaction_input) =
  assoc_to_yojson
    [
      ("reactionValue", Some (reaction_value_to_yojson x.reaction_value));
      ("commentId", Some (comment_id_to_yojson x.comment_id));
    ]

let pull_request_event_type_to_yojson (x : pull_request_event_type) =
  match x with
  | PULL_REQUEST_APPROVAL_STATE_CHANGED -> `String "PULL_REQUEST_APPROVAL_STATE_CHANGED"
  | PULL_REQUEST_APPROVAL_RULE_OVERRIDDEN -> `String "PULL_REQUEST_APPROVAL_RULE_OVERRIDDEN"
  | PULL_REQUEST_APPROVAL_RULE_DELETED -> `String "PULL_REQUEST_APPROVAL_RULE_DELETED"
  | PULL_REQUEST_APPROVAL_RULE_UPDATED -> `String "PULL_REQUEST_APPROVAL_RULE_UPDATED"
  | PULL_REQUEST_APPROVAL_RULE_CREATED -> `String "PULL_REQUEST_APPROVAL_RULE_CREATED"
  | PULL_REQUEST_MERGE_STATE_CHANGED -> `String "PULL_REQUEST_MERGE_STATE_CHANGED"
  | PULL_REQUEST_SOURCE_REFERENCE_UPDATED -> `String "PULL_REQUEST_SOURCE_REFERENCE_UPDATED"
  | PULL_REQUEST_STATUS_CHANGED -> `String "PULL_REQUEST_STATUS_CHANGED"
  | PULL_REQUEST_CREATED -> `String "PULL_REQUEST_CREATED"
  | Unknown_value v -> `String v

let override_status_to_yojson (x : override_status) =
  match x with
  | REVOKE -> `String "REVOKE"
  | OVERRIDE -> `String "OVERRIDE"
  | Unknown_value v -> `String v

let post_comment_reply_input_to_yojson (x : post_comment_reply_input) =
  assoc_to_yojson
    [
      ("content", Some (content_to_yojson x.content));
      ( "clientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("inReplyTo", Some (comment_id_to_yojson x.in_reply_to));
    ]

let position_to_yojson = long_to_yojson

let location_to_yojson (x : location) =
  assoc_to_yojson
    [
      ( "relativeFileVersion",
        option_to_yojson relative_file_version_enum_to_yojson x.relative_file_version );
      ("filePosition", option_to_yojson position_to_yojson x.file_position);
      ("filePath", option_to_yojson path_to_yojson x.file_path);
    ]

let post_comment_for_pull_request_input_to_yojson (x : post_comment_for_pull_request_input) =
  assoc_to_yojson
    [
      ( "clientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("content", Some (content_to_yojson x.content));
      ("location", option_to_yojson location_to_yojson x.location);
      ("afterCommitId", Some (commit_id_to_yojson x.after_commit_id));
      ("beforeCommitId", Some (commit_id_to_yojson x.before_commit_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let post_comment_for_compared_commit_input_to_yojson (x : post_comment_for_compared_commit_input) =
  assoc_to_yojson
    [
      ( "clientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("content", Some (content_to_yojson x.content));
      ("location", option_to_yojson location_to_yojson x.location);
      ("afterCommitId", Some (commit_id_to_yojson x.after_commit_id));
      ("beforeCommitId", option_to_yojson commit_id_to_yojson x.before_commit_id);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let override_pull_request_approval_rules_input_to_yojson
    (x : override_pull_request_approval_rules_input) =
  assoc_to_yojson
    [
      ("overrideStatus", Some (override_status_to_yojson x.override_status));
      ("revisionId", Some (revision_id_to_yojson x.revision_id));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let order_enum_to_yojson (x : order_enum) =
  match x with
  | DESCENDING -> `String "descending"
  | ASCENDING -> `String "ascending"
  | Unknown_value v -> `String v

let next_token_to_yojson = string_to_yojson

let conflict_detail_level_type_enum_to_yojson (x : conflict_detail_level_type_enum) =
  match x with
  | LINE_LEVEL -> `String "LINE_LEVEL"
  | FILE_LEVEL -> `String "FILE_LEVEL"
  | Unknown_value v -> `String v

let conflict_resolution_strategy_type_enum_to_yojson (x : conflict_resolution_strategy_type_enum) =
  match x with
  | AUTOMERGE -> `String "AUTOMERGE"
  | ACCEPT_DESTINATION -> `String "ACCEPT_DESTINATION"
  | ACCEPT_SOURCE -> `String "ACCEPT_SOURCE"
  | NONE -> `String "NONE"
  | Unknown_value v -> `String v

let keep_empty_folders_to_yojson = bool_to_yojson

let delete_file_entry_to_yojson (x : delete_file_entry) =
  assoc_to_yojson [ ("filePath", Some (path_to_yojson x.file_path)) ]

let delete_file_entries_to_yojson tree = list_to_yojson delete_file_entry_to_yojson tree

let conflict_resolution_to_yojson (x : conflict_resolution) =
  assoc_to_yojson
    [
      ("setFileModes", option_to_yojson set_file_mode_entries_to_yojson x.set_file_modes);
      ("deleteFiles", option_to_yojson delete_file_entries_to_yojson x.delete_files);
      ("replaceContents", option_to_yojson replace_content_entries_to_yojson x.replace_contents);
    ]

let merge_pull_request_by_three_way_input_to_yojson (x : merge_pull_request_by_three_way_input) =
  assoc_to_yojson
    [
      ("conflictResolution", option_to_yojson conflict_resolution_to_yojson x.conflict_resolution);
      ("keepEmptyFolders", option_to_yojson keep_empty_folders_to_yojson x.keep_empty_folders);
      ("email", option_to_yojson email_to_yojson x.email);
      ("authorName", option_to_yojson name_to_yojson x.author_name);
      ("commitMessage", option_to_yojson message_to_yojson x.commit_message);
      ( "conflictResolutionStrategy",
        option_to_yojson conflict_resolution_strategy_type_enum_to_yojson
          x.conflict_resolution_strategy );
      ( "conflictDetailLevel",
        option_to_yojson conflict_detail_level_type_enum_to_yojson x.conflict_detail_level );
      ("sourceCommitId", option_to_yojson object_id_to_yojson x.source_commit_id);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let merge_pull_request_by_squash_input_to_yojson (x : merge_pull_request_by_squash_input) =
  assoc_to_yojson
    [
      ("conflictResolution", option_to_yojson conflict_resolution_to_yojson x.conflict_resolution);
      ("keepEmptyFolders", option_to_yojson keep_empty_folders_to_yojson x.keep_empty_folders);
      ("email", option_to_yojson email_to_yojson x.email);
      ("authorName", option_to_yojson name_to_yojson x.author_name);
      ("commitMessage", option_to_yojson message_to_yojson x.commit_message);
      ( "conflictResolutionStrategy",
        option_to_yojson conflict_resolution_strategy_type_enum_to_yojson
          x.conflict_resolution_strategy );
      ( "conflictDetailLevel",
        option_to_yojson conflict_detail_level_type_enum_to_yojson x.conflict_detail_level );
      ("sourceCommitId", option_to_yojson object_id_to_yojson x.source_commit_id);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let merge_pull_request_by_fast_forward_input_to_yojson
    (x : merge_pull_request_by_fast_forward_input) =
  assoc_to_yojson
    [
      ("sourceCommitId", option_to_yojson object_id_to_yojson x.source_commit_id);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let commit_name_to_yojson = string_to_yojson

let merge_branches_by_three_way_input_to_yojson (x : merge_branches_by_three_way_input) =
  assoc_to_yojson
    [
      ("conflictResolution", option_to_yojson conflict_resolution_to_yojson x.conflict_resolution);
      ("keepEmptyFolders", option_to_yojson keep_empty_folders_to_yojson x.keep_empty_folders);
      ("commitMessage", option_to_yojson message_to_yojson x.commit_message);
      ("email", option_to_yojson email_to_yojson x.email);
      ("authorName", option_to_yojson name_to_yojson x.author_name);
      ( "conflictResolutionStrategy",
        option_to_yojson conflict_resolution_strategy_type_enum_to_yojson
          x.conflict_resolution_strategy );
      ( "conflictDetailLevel",
        option_to_yojson conflict_detail_level_type_enum_to_yojson x.conflict_detail_level );
      ("targetBranch", option_to_yojson branch_name_to_yojson x.target_branch);
      ("destinationCommitSpecifier", Some (commit_name_to_yojson x.destination_commit_specifier));
      ("sourceCommitSpecifier", Some (commit_name_to_yojson x.source_commit_specifier));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let merge_branches_by_squash_input_to_yojson (x : merge_branches_by_squash_input) =
  assoc_to_yojson
    [
      ("conflictResolution", option_to_yojson conflict_resolution_to_yojson x.conflict_resolution);
      ("keepEmptyFolders", option_to_yojson keep_empty_folders_to_yojson x.keep_empty_folders);
      ("commitMessage", option_to_yojson message_to_yojson x.commit_message);
      ("email", option_to_yojson email_to_yojson x.email);
      ("authorName", option_to_yojson name_to_yojson x.author_name);
      ( "conflictResolutionStrategy",
        option_to_yojson conflict_resolution_strategy_type_enum_to_yojson
          x.conflict_resolution_strategy );
      ( "conflictDetailLevel",
        option_to_yojson conflict_detail_level_type_enum_to_yojson x.conflict_detail_level );
      ("targetBranch", option_to_yojson branch_name_to_yojson x.target_branch);
      ("destinationCommitSpecifier", Some (commit_name_to_yojson x.destination_commit_specifier));
      ("sourceCommitSpecifier", Some (commit_name_to_yojson x.source_commit_specifier));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let merge_branches_by_fast_forward_input_to_yojson (x : merge_branches_by_fast_forward_input) =
  assoc_to_yojson
    [
      ("targetBranch", option_to_yojson branch_name_to_yojson x.target_branch);
      ("destinationCommitSpecifier", Some (commit_name_to_yojson x.destination_commit_specifier));
      ("sourceCommitSpecifier", Some (commit_name_to_yojson x.source_commit_specifier));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let max_results_to_yojson = int_to_yojson

let list_tags_for_resource_input_to_yojson (x : list_tags_for_resource_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("resourceArn", Some (resource_arn_to_yojson x.resource_arn));
    ]

let list_repositories_input_to_yojson (x : list_repositories_input) =
  assoc_to_yojson
    [
      ("order", option_to_yojson order_enum_to_yojson x.order);
      ("sortBy", option_to_yojson sort_by_enum_to_yojson x.sort_by);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let list_repositories_for_approval_rule_template_input_to_yojson
    (x : list_repositories_for_approval_rule_template_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "approvalRuleTemplateName",
        Some (approval_rule_template_name_to_yojson x.approval_rule_template_name) );
    ]

let list_pull_requests_input_to_yojson (x : list_pull_requests_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "pullRequestStatus",
        option_to_yojson pull_request_status_enum_to_yojson x.pull_request_status );
      ("authorArn", option_to_yojson arn_to_yojson x.author_arn);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let limit_to_yojson = int_to_yojson

let list_file_commit_history_request_to_yojson (x : list_file_commit_history_request) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("maxResults", option_to_yojson limit_to_yojson x.max_results);
      ("filePath", Some (path_to_yojson x.file_path));
      ("commitSpecifier", option_to_yojson commit_name_to_yojson x.commit_specifier);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let list_branches_input_to_yojson (x : list_branches_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let list_associated_approval_rule_templates_for_repository_input_to_yojson
    (x : list_associated_approval_rule_templates_for_repository_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let list_approval_rule_templates_input_to_yojson (x : list_approval_rule_templates_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
    ]

let get_repository_triggers_input_to_yojson (x : get_repository_triggers_input) =
  assoc_to_yojson [ ("repositoryName", Some (repository_name_to_yojson x.repository_name)) ]

let get_repository_input_to_yojson (x : get_repository_input) =
  assoc_to_yojson [ ("repositoryName", Some (repository_name_to_yojson x.repository_name)) ]

let get_pull_request_override_state_input_to_yojson (x : get_pull_request_override_state_input) =
  assoc_to_yojson
    [
      ("revisionId", Some (revision_id_to_yojson x.revision_id));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let get_pull_request_input_to_yojson (x : get_pull_request_input) =
  assoc_to_yojson [ ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id)) ]

let get_pull_request_approval_states_input_to_yojson (x : get_pull_request_approval_states_input) =
  assoc_to_yojson
    [
      ("revisionId", Some (revision_id_to_yojson x.revision_id));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let get_merge_options_input_to_yojson (x : get_merge_options_input) =
  assoc_to_yojson
    [
      ( "conflictResolutionStrategy",
        option_to_yojson conflict_resolution_strategy_type_enum_to_yojson
          x.conflict_resolution_strategy );
      ( "conflictDetailLevel",
        option_to_yojson conflict_detail_level_type_enum_to_yojson x.conflict_detail_level );
      ("destinationCommitSpecifier", Some (commit_name_to_yojson x.destination_commit_specifier));
      ("sourceCommitSpecifier", Some (commit_name_to_yojson x.source_commit_specifier));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let get_merge_conflicts_input_to_yojson (x : get_merge_conflicts_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "conflictResolutionStrategy",
        option_to_yojson conflict_resolution_strategy_type_enum_to_yojson
          x.conflict_resolution_strategy );
      ("maxConflictFiles", option_to_yojson max_results_to_yojson x.max_conflict_files);
      ( "conflictDetailLevel",
        option_to_yojson conflict_detail_level_type_enum_to_yojson x.conflict_detail_level );
      ("mergeOption", Some (merge_option_type_enum_to_yojson x.merge_option));
      ("sourceCommitSpecifier", Some (commit_name_to_yojson x.source_commit_specifier));
      ("destinationCommitSpecifier", Some (commit_name_to_yojson x.destination_commit_specifier));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let get_merge_commit_input_to_yojson (x : get_merge_commit_input) =
  assoc_to_yojson
    [
      ( "conflictResolutionStrategy",
        option_to_yojson conflict_resolution_strategy_type_enum_to_yojson
          x.conflict_resolution_strategy );
      ( "conflictDetailLevel",
        option_to_yojson conflict_detail_level_type_enum_to_yojson x.conflict_detail_level );
      ("destinationCommitSpecifier", Some (commit_name_to_yojson x.destination_commit_specifier));
      ("sourceCommitSpecifier", Some (commit_name_to_yojson x.source_commit_specifier));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let get_folder_input_to_yojson (x : get_folder_input) =
  assoc_to_yojson
    [
      ("folderPath", Some (path_to_yojson x.folder_path));
      ("commitSpecifier", option_to_yojson commit_name_to_yojson x.commit_specifier);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let get_file_input_to_yojson (x : get_file_input) =
  assoc_to_yojson
    [
      ("filePath", Some (path_to_yojson x.file_path));
      ("commitSpecifier", option_to_yojson commit_name_to_yojson x.commit_specifier);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let get_differences_input_to_yojson (x : get_differences_input) =
  assoc_to_yojson
    [
      ("NextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("MaxResults", option_to_yojson limit_to_yojson x.max_results);
      ("afterPath", option_to_yojson path_to_yojson x.after_path);
      ("beforePath", option_to_yojson path_to_yojson x.before_path);
      ("afterCommitSpecifier", Some (commit_name_to_yojson x.after_commit_specifier));
      ("beforeCommitSpecifier", option_to_yojson commit_name_to_yojson x.before_commit_specifier);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let get_commit_input_to_yojson (x : get_commit_input) =
  assoc_to_yojson
    [
      ("commitId", Some (object_id_to_yojson x.commit_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let get_comments_for_pull_request_input_to_yojson (x : get_comments_for_pull_request_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("afterCommitId", option_to_yojson commit_id_to_yojson x.after_commit_id);
      ("beforeCommitId", option_to_yojson commit_id_to_yojson x.before_commit_id);
      ("repositoryName", option_to_yojson repository_name_to_yojson x.repository_name);
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let get_comments_for_compared_commit_input_to_yojson (x : get_comments_for_compared_commit_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("afterCommitId", Some (commit_id_to_yojson x.after_commit_id));
      ("beforeCommitId", option_to_yojson commit_id_to_yojson x.before_commit_id);
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let get_comment_reactions_input_to_yojson (x : get_comment_reactions_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("reactionUserArn", option_to_yojson arn_to_yojson x.reaction_user_arn);
      ("commentId", Some (comment_id_to_yojson x.comment_id));
    ]

let get_comment_input_to_yojson (x : get_comment_input) =
  assoc_to_yojson [ ("commentId", Some (comment_id_to_yojson x.comment_id)) ]

let get_branch_input_to_yojson (x : get_branch_input) =
  assoc_to_yojson
    [
      ("branchName", option_to_yojson branch_name_to_yojson x.branch_name);
      ("repositoryName", option_to_yojson repository_name_to_yojson x.repository_name);
    ]

let get_blob_input_to_yojson (x : get_blob_input) =
  assoc_to_yojson
    [
      ("blobId", Some (object_id_to_yojson x.blob_id));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let get_approval_rule_template_input_to_yojson (x : get_approval_rule_template_input) =
  assoc_to_yojson
    [
      ( "approvalRuleTemplateName",
        Some (approval_rule_template_name_to_yojson x.approval_rule_template_name) );
    ]

let file_paths_to_yojson tree = list_to_yojson path_to_yojson tree

let evaluate_pull_request_approval_rules_input_to_yojson
    (x : evaluate_pull_request_approval_rules_input) =
  assoc_to_yojson
    [
      ("revisionId", Some (revision_id_to_yojson x.revision_id));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let disassociate_approval_rule_template_from_repository_input_to_yojson
    (x : disassociate_approval_rule_template_from_repository_input) =
  assoc_to_yojson
    [
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ( "approvalRuleTemplateName",
        Some (approval_rule_template_name_to_yojson x.approval_rule_template_name) );
    ]

let describe_pull_request_events_input_to_yojson (x : describe_pull_request_events_input) =
  assoc_to_yojson
    [
      ("maxResults", option_to_yojson max_results_to_yojson x.max_results);
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ("actorArn", option_to_yojson arn_to_yojson x.actor_arn);
      ( "pullRequestEventType",
        option_to_yojson pull_request_event_type_to_yojson x.pull_request_event_type );
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let describe_merge_conflicts_input_to_yojson (x : describe_merge_conflicts_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "conflictResolutionStrategy",
        option_to_yojson conflict_resolution_strategy_type_enum_to_yojson
          x.conflict_resolution_strategy );
      ( "conflictDetailLevel",
        option_to_yojson conflict_detail_level_type_enum_to_yojson x.conflict_detail_level );
      ("filePath", Some (path_to_yojson x.file_path));
      ("maxMergeHunks", option_to_yojson max_results_to_yojson x.max_merge_hunks);
      ("mergeOption", Some (merge_option_type_enum_to_yojson x.merge_option));
      ("sourceCommitSpecifier", Some (commit_name_to_yojson x.source_commit_specifier));
      ("destinationCommitSpecifier", Some (commit_name_to_yojson x.destination_commit_specifier));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let delete_repository_input_to_yojson (x : delete_repository_input) =
  assoc_to_yojson [ ("repositoryName", Some (repository_name_to_yojson x.repository_name)) ]

let delete_pull_request_approval_rule_input_to_yojson (x : delete_pull_request_approval_rule_input)
    =
  assoc_to_yojson
    [
      ("approvalRuleName", Some (approval_rule_name_to_yojson x.approval_rule_name));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let delete_file_input_to_yojson (x : delete_file_input) =
  assoc_to_yojson
    [
      ("email", option_to_yojson email_to_yojson x.email);
      ("name", option_to_yojson name_to_yojson x.name);
      ("commitMessage", option_to_yojson message_to_yojson x.commit_message);
      ("keepEmptyFolders", option_to_yojson keep_empty_folders_to_yojson x.keep_empty_folders);
      ("parentCommitId", Some (commit_id_to_yojson x.parent_commit_id));
      ("filePath", Some (path_to_yojson x.file_path));
      ("branchName", Some (branch_name_to_yojson x.branch_name));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let delete_comment_content_input_to_yojson (x : delete_comment_content_input) =
  assoc_to_yojson [ ("commentId", Some (comment_id_to_yojson x.comment_id)) ]

let delete_branch_input_to_yojson (x : delete_branch_input) =
  assoc_to_yojson
    [
      ("branchName", Some (branch_name_to_yojson x.branch_name));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let delete_approval_rule_template_input_to_yojson (x : delete_approval_rule_template_input) =
  assoc_to_yojson
    [
      ( "approvalRuleTemplateName",
        Some (approval_rule_template_name_to_yojson x.approval_rule_template_name) );
    ]

let create_unreferenced_merge_commit_input_to_yojson (x : create_unreferenced_merge_commit_input) =
  assoc_to_yojson
    [
      ("conflictResolution", option_to_yojson conflict_resolution_to_yojson x.conflict_resolution);
      ("keepEmptyFolders", option_to_yojson keep_empty_folders_to_yojson x.keep_empty_folders);
      ("commitMessage", option_to_yojson message_to_yojson x.commit_message);
      ("email", option_to_yojson email_to_yojson x.email);
      ("authorName", option_to_yojson name_to_yojson x.author_name);
      ( "conflictResolutionStrategy",
        option_to_yojson conflict_resolution_strategy_type_enum_to_yojson
          x.conflict_resolution_strategy );
      ( "conflictDetailLevel",
        option_to_yojson conflict_detail_level_type_enum_to_yojson x.conflict_detail_level );
      ("mergeOption", Some (merge_option_type_enum_to_yojson x.merge_option));
      ("destinationCommitSpecifier", Some (commit_name_to_yojson x.destination_commit_specifier));
      ("sourceCommitSpecifier", Some (commit_name_to_yojson x.source_commit_specifier));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let create_repository_input_to_yojson (x : create_repository_input) =
  assoc_to_yojson
    [
      ("kmsKeyId", option_to_yojson kms_key_id_to_yojson x.kms_key_id);
      ("tags", option_to_yojson tags_map_to_yojson x.tags);
      ( "repositoryDescription",
        option_to_yojson repository_description_to_yojson x.repository_description );
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let create_pull_request_input_to_yojson (x : create_pull_request_input) =
  assoc_to_yojson
    [
      ( "clientRequestToken",
        Some
          (client_request_token_to_yojson
             (match x.client_request_token with Some v -> v | None -> Smaws_Lib.Uuid.generate ()))
      );
      ("targets", Some (target_list_to_yojson x.targets));
      ("description", option_to_yojson description_to_yojson x.description);
      ("title", Some (title_to_yojson x.title));
    ]

let create_pull_request_approval_rule_input_to_yojson (x : create_pull_request_approval_rule_input)
    =
  assoc_to_yojson
    [
      ("approvalRuleContent", Some (approval_rule_content_to_yojson x.approval_rule_content));
      ("approvalRuleName", Some (approval_rule_name_to_yojson x.approval_rule_name));
      ("pullRequestId", Some (pull_request_id_to_yojson x.pull_request_id));
    ]

let create_commit_input_to_yojson (x : create_commit_input) =
  assoc_to_yojson
    [
      ("setFileModes", option_to_yojson set_file_mode_entries_to_yojson x.set_file_modes);
      ("deleteFiles", option_to_yojson delete_file_entries_to_yojson x.delete_files);
      ("putFiles", option_to_yojson put_file_entries_to_yojson x.put_files);
      ("keepEmptyFolders", option_to_yojson keep_empty_folders_to_yojson x.keep_empty_folders);
      ("commitMessage", option_to_yojson message_to_yojson x.commit_message);
      ("email", option_to_yojson email_to_yojson x.email);
      ("authorName", option_to_yojson name_to_yojson x.author_name);
      ("parentCommitId", option_to_yojson commit_id_to_yojson x.parent_commit_id);
      ("branchName", Some (branch_name_to_yojson x.branch_name));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let create_branch_input_to_yojson (x : create_branch_input) =
  assoc_to_yojson
    [
      ("commitId", Some (commit_id_to_yojson x.commit_id));
      ("branchName", Some (branch_name_to_yojson x.branch_name));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let create_approval_rule_template_input_to_yojson (x : create_approval_rule_template_input) =
  assoc_to_yojson
    [
      ( "approvalRuleTemplateDescription",
        option_to_yojson approval_rule_template_description_to_yojson
          x.approval_rule_template_description );
      ( "approvalRuleTemplateContent",
        Some (approval_rule_template_content_to_yojson x.approval_rule_template_content) );
      ( "approvalRuleTemplateName",
        Some (approval_rule_template_name_to_yojson x.approval_rule_template_name) );
    ]

let commit_ids_input_list_to_yojson tree = list_to_yojson object_id_to_yojson tree

let batch_get_repositories_input_to_yojson (x : batch_get_repositories_input) =
  assoc_to_yojson [ ("repositoryNames", Some (repository_name_list_to_yojson x.repository_names)) ]

let batch_get_commits_input_to_yojson (x : batch_get_commits_input) =
  assoc_to_yojson
    [
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ("commitIds", Some (commit_ids_input_list_to_yojson x.commit_ids));
    ]

let batch_disassociate_approval_rule_template_from_repositories_input_to_yojson
    (x : batch_disassociate_approval_rule_template_from_repositories_input) =
  assoc_to_yojson
    [
      ("repositoryNames", Some (repository_name_list_to_yojson x.repository_names));
      ( "approvalRuleTemplateName",
        Some (approval_rule_template_name_to_yojson x.approval_rule_template_name) );
    ]

let batch_describe_merge_conflicts_input_to_yojson (x : batch_describe_merge_conflicts_input) =
  assoc_to_yojson
    [
      ("nextToken", option_to_yojson next_token_to_yojson x.next_token);
      ( "conflictResolutionStrategy",
        option_to_yojson conflict_resolution_strategy_type_enum_to_yojson
          x.conflict_resolution_strategy );
      ( "conflictDetailLevel",
        option_to_yojson conflict_detail_level_type_enum_to_yojson x.conflict_detail_level );
      ("filePaths", option_to_yojson file_paths_to_yojson x.file_paths);
      ("maxConflictFiles", option_to_yojson max_results_to_yojson x.max_conflict_files);
      ("maxMergeHunks", option_to_yojson max_results_to_yojson x.max_merge_hunks);
      ("mergeOption", Some (merge_option_type_enum_to_yojson x.merge_option));
      ("sourceCommitSpecifier", Some (commit_name_to_yojson x.source_commit_specifier));
      ("destinationCommitSpecifier", Some (commit_name_to_yojson x.destination_commit_specifier));
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
    ]

let batch_associate_approval_rule_template_with_repositories_input_to_yojson
    (x : batch_associate_approval_rule_template_with_repositories_input) =
  assoc_to_yojson
    [
      ("repositoryNames", Some (repository_name_list_to_yojson x.repository_names));
      ( "approvalRuleTemplateName",
        Some (approval_rule_template_name_to_yojson x.approval_rule_template_name) );
    ]

let associate_approval_rule_template_with_repository_input_to_yojson
    (x : associate_approval_rule_template_with_repository_input) =
  assoc_to_yojson
    [
      ("repositoryName", Some (repository_name_to_yojson x.repository_name));
      ( "approvalRuleTemplateName",
        Some (approval_rule_template_name_to_yojson x.approval_rule_template_name) );
    ]
