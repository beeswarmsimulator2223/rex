-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups
-- Decompile time: 3.09 ms

local _script = script
require(_script.Analytics.EventNames)
require(_script.Common.Types)
require(_script.Common.getGroupSduiPageConfig)

return {
    GroupsInExperienceApp = require(_script.GroupsInExperienceApp),
    GroupsList = require(_script.Components.GroupsList),
    GroupsPage = require(_script.Components.GroupsPage),
    Common = require(_script.Common),
    Networking = require(_script.Networking),
    Contexts = require(_script.Contexts),
    Hooks = require(_script.Hooks),
    Navigation = require(_script.Navigation),
    CommunityListRouting = require(_script.CommunityListRouting),
    getCommunityLinkRouting = function() -- Line: 36; upvalues: _script (val)
        return require(_script.CommunityLinkRouting)
    end,
    getGroupSidebar = function() -- Line: 42; upvalues: _script (val)
        return require(_script.Common.GroupSidebar)
    end,
    getGroupHeader = function() -- Line: 47; upvalues: _script (val)
        return require(_script.Common.GroupHeader)
    end,
    getGroupMembers = function() -- Line: 51; upvalues: _script (val)
        return require(_script.Common.GroupMembers)
    end,
    ["jest.config"] = script["jest.config"],
}