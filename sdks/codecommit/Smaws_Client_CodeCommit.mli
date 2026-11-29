[@@@ocaml.text
"This is the {i CodeCommit API Reference}. This reference provides descriptions of the operations \
 and data types for CodeCommit API along with usage examples.\n\n\
\ You can use the CodeCommit API to work with the following objects:\n\n\
\ Repositories, by calling the following:\n\n\
\ \n\
 {ul {- {!module-BatchGetRepositories}, which returns information about one or more repositories \
 associated with your Amazon Web Services account.} {- {!module-CreateRepository}, which creates \
 an CodeCommit repository.} {- {!module-DeleteRepository}, which deletes an CodeCommit \
 repository.} {- {!module-GetRepository}, which returns information about a specified repository.} \
 {- {!module-ListRepositories}, which lists all CodeCommit repositories associated with your \
 Amazon Web Services account.} {- {!module-UpdateRepositoryDescription}, which sets or updates the \
 description of the repository.} {- {!module-UpdateRepositoryEncryptionKey}, which updates the Key \
 Management Service encryption key used to encrypt and decrypt a repository.} {- \
 {!module-UpdateRepositoryName}, which changes the name of the repository. If you change the name \
 of a repository, no other users of that repository can access it until you send them the new \
 HTTPS or SSH URL to use.}}\n\
\ Branches, by calling the following:\n\n\
\ \n\
 {ul {- {!module-CreateBranch}, which creates a branch in a specified repository.} {- \
 {!module-DeleteBranch}, which deletes the specified branch in a repository unless it is the \
 default branch.} {- {!module-GetBranch}, which returns information about a specified branch.} {- \
 {!module-ListBranches}, which lists all branches for a specified repository.} {- \
 {!module-UpdateDefaultBranch}, which changes the default branch for a repository.}}\n\
\ Files, by calling the following:\n\n\
\ \n\
 {ul {- {!module-DeleteFile}, which deletes the content of a specified file from a specified \
 branch.} {- {!module-GetBlob}, which returns the base-64 encoded content of an individual Git \
 blob object in a repository.} {- {!module-GetFile}, which returns the base-64 encoded content of \
 a specified file.} {- {!module-GetFolder}, which returns the contents of a specified folder or \
 directory.} {- {!module-ListFileCommitHistory}, which retrieves a list of commits and changes to \
 a specified file.} {- {!module-PutFile}, which adds or modifies a single file in a specified \
 repository and branch.}}\n\
\ Commits, by calling the following:\n\n\
\ \n\
 {ul {- {!module-BatchGetCommits}, which returns information about one or more commits in a \
 repository.} {- {!module-CreateCommit}, which creates a commit for changes to a repository.} {- \
 {!module-GetCommit}, which returns information about a commit, including commit messages and \
 author and committer information.} {- {!module-GetDifferences}, which returns information about \
 the differences in a valid commit specifier (such as a branch, tag, HEAD, commit ID, or other \
 fully qualified reference).}}\n\
\ Merges, by calling the following:\n\n\
\ \n\
 {ul {- {!module-BatchDescribeMergeConflicts}, which returns information about conflicts in a \
 merge between commits in a repository.} {- {!module-CreateUnreferencedMergeCommit}, which creates \
 an unreferenced commit between two branches or commits for the purpose of comparing them and \
 identifying any potential conflicts.} {- {!module-DescribeMergeConflicts}, which returns \
 information about merge conflicts between the base, source, and destination versions of a file in \
 a potential merge.} {- {!module-GetMergeCommit}, which returns information about the merge \
 between a source and destination commit.} {- {!module-GetMergeConflicts}, which returns \
 information about merge conflicts between the source and destination branch in a pull request.} \
 {- {!module-GetMergeOptions}, which returns information about the available merge options between \
 two branches or commit specifiers.} {- {!module-MergeBranchesByFastForward}, which merges two \
 branches using the fast-forward merge option.} {- {!module-MergeBranchesBySquash}, which merges \
 two branches using the squash merge option.} {- {!module-MergeBranchesByThreeWay}, which merges \
 two branches using the three-way merge option.}}\n\
\ Pull requests, by calling the following:\n\n\
\ \n\
 {ul {- {!module-CreatePullRequest}, which creates a pull request in a specified repository.} {- \
 {!module-CreatePullRequestApprovalRule}, which creates an approval rule for a specified pull \
 request.} {- {!module-DeletePullRequestApprovalRule}, which deletes an approval rule for a \
 specified pull request.} {- {!module-DescribePullRequestEvents}, which returns information about \
 one or more pull request events.} {- {!module-EvaluatePullRequestApprovalRules}, which evaluates \
 whether a pull request has met all the conditions specified in its associated approval rules.} {- \
 {!module-GetCommentsForPullRequest}, which returns information about comments on a specified pull \
 request.} {- {!module-GetPullRequest}, which returns information about a specified pull request.} \
 {- {!module-GetPullRequestApprovalStates}, which returns information about the approval states \
 for a specified pull request.} {- {!module-GetPullRequestOverrideState}, which returns \
 information about whether approval rules have been set aside (overriden) for a pull request, and \
 if so, the Amazon Resource Name (ARN) of the user or identity that overrode the rules and their \
 requirements for the pull request.} {- {!module-ListPullRequests}, which lists all pull requests \
 for a repository.} {- {!module-MergePullRequestByFastForward}, which merges the source \
 destination branch of a pull request into the specified destination branch for that pull request \
 using the fast-forward merge option.} {- {!module-MergePullRequestBySquash}, which merges the \
 source destination branch of a pull request into the specified destination branch for that pull \
 request using the squash merge option.} {- {!module-MergePullRequestByThreeWay}, which merges the \
 source destination branch of a pull request into the specified destination branch for that pull \
 request using the three-way merge option.} {- {!module-OverridePullRequestApprovalRules}, which \
 sets aside all approval rule requirements for a pull request.} {- \
 {!module-PostCommentForPullRequest}, which posts a comment to a pull request at the specified \
 line, file, or request.} {- {!module-UpdatePullRequestApprovalRuleContent}, which updates the \
 structure of an approval rule for a pull request.} {- {!module-UpdatePullRequestApprovalState}, \
 which updates the state of an approval on a pull request.} {- \
 {!module-UpdatePullRequestDescription}, which updates the description of a pull request.} {- \
 {!module-UpdatePullRequestStatus}, which updates the status of a pull request.} {- \
 {!module-UpdatePullRequestTitle}, which updates the title of a pull request.}}\n\
\ Approval rule templates, by calling the following:\n\n\
\ \n\
 {ul {- {!module-AssociateApprovalRuleTemplateWithRepository}, which associates a template with a \
 specified repository. After the template is associated with a repository, CodeCommit creates \
 approval rules that match the template conditions on every pull request created in the specified \
 repository.} {- {!module-BatchAssociateApprovalRuleTemplateWithRepositories}, which associates a \
 template with one or more specified repositories. After the template is associated with a \
 repository, CodeCommit creates approval rules that match the template conditions on every pull \
 request created in the specified repositories.} {- \
 {!module-BatchDisassociateApprovalRuleTemplateFromRepositories}, which removes the association \
 between a template and specified repositories so that approval rules based on the template are \
 not automatically created when pull requests are created in those repositories.} {- \
 {!module-CreateApprovalRuleTemplate}, which creates a template for approval rules that can then \
 be associated with one or more repositories in your Amazon Web Services account.} {- \
 {!module-DeleteApprovalRuleTemplate}, which deletes the specified template. It does not remove \
 approval rules on pull requests already created with the template.} {- \
 {!module-DisassociateApprovalRuleTemplateFromRepository}, which removes the association between a \
 template and a repository so that approval rules based on the template are not automatically \
 created when pull requests are created in the specified repository.} {- \
 {!module-GetApprovalRuleTemplate}, which returns information about an approval rule template.} {- \
 {!module-ListApprovalRuleTemplates}, which lists all approval rule templates in the Amazon Web \
 Services Region in your Amazon Web Services account.} {- \
 {!module-ListAssociatedApprovalRuleTemplatesForRepository}, which lists all approval rule \
 templates that are associated with a specified repository.} {- \
 {!module-ListRepositoriesForApprovalRuleTemplate}, which lists all repositories associated with \
 the specified approval rule template.} {- {!module-UpdateApprovalRuleTemplateDescription}, which \
 updates the description of an approval rule template.} {- \
 {!module-UpdateApprovalRuleTemplateName}, which updates the name of an approval rule template.} \
 {- {!module-UpdateApprovalRuleTemplateContent}, which updates the content of an approval rule \
 template.}}\n\
\ Comments in a repository, by calling the following:\n\n\
\ \n\
 {ul {- {!module-DeleteCommentContent}, which deletes the content of a comment on a commit in a \
 repository.} {- {!module-GetComment}, which returns information about a comment on a commit.} {- \
 {!module-GetCommentReactions}, which returns information about emoji reactions to comments.} {- \
 {!module-GetCommentsForComparedCommit}, which returns information about comments on the \
 comparison between two commit specifiers in a repository.} {- \
 {!module-PostCommentForComparedCommit}, which creates a comment on the comparison between two \
 commit specifiers in a repository.} {- {!module-PostCommentReply}, which creates a reply to a \
 comment.} {- {!module-PutCommentReaction}, which creates or updates an emoji reaction to a \
 comment.} {- {!module-UpdateComment}, which updates the content of a comment on a commit in a \
 repository.}}\n\
\ Tags used to tag resources in CodeCommit (not Git tags), by calling the following:\n\n\
\ \n\
 {ul {- {!module-ListTagsForResource}, which gets information about Amazon Web Servicestags for a \
 specified Amazon Resource Name (ARN) in CodeCommit.} {- {!module-TagResource}, which adds or \
 updates tags for a resource in CodeCommit.} {- {!module-UntagResource}, which removes tags for a \
 resource in CodeCommit.}}\n\
\ Triggers, by calling the following:\n\n\
\ \n\
 {ul {- {!module-GetRepositoryTriggers}, which returns information about triggers configured for a \
 repository.} {- {!module-PutRepositoryTriggers}, which replaces all triggers for a repository and \
 can be used to create or delete triggers.} {- {!module-TestRepositoryTriggers}, which tests the \
 functionality of a repository trigger by sending data to the trigger target.}}\n\
\ For information about how to use CodeCommit, see the {{: \
 https://docs.aws.amazon.com/codecommit/latest/userguide/welcome.html }CodeCommit User Guide}.\n\n\
 CodeCommit client library built on EIO."]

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
