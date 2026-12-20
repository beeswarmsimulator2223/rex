-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Common.GroupMembers
-- Decompile time: 0.60 ms

local Groups = script:FindFirstAncestor("Groups")
local getGroupSduiPageConfig = require(Groups.Common.getGroupSduiPageConfig)

return table.freeze({
    getPageConfig = function(a1, a2, a3)
        -- Line: 11
        -- upvalues: getGroupSduiPageConfig (val)
        -- types: a1: string, a2: string, a3: string?
        return getGroupSduiPageConfig.getGroupSduiPageConfig("members", a1, a2, nil, a3)
    end,
    fetchPage = require(Groups.Common.fetchGroupSduiPage),
})