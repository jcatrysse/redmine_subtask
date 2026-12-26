require File.dirname(__FILE__) + '/redmine_subtask/subtask_listener'

module RedmineSubtask
  # A project keeps its issue_templates module when that plugin is removed from Redmine
  def self.issue_templates?(project)
    Redmine::Plugin.installed?(:redmine_issue_templates) && project.module_enabled?(:issue_templates)
  end
end
