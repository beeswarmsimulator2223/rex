-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui.CustomForm.fetchGroupCustomFormResults
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("GroupPeekSdui")).Parent
require(Parent.CustomForms)

local getGroupCustomFormUrl = require(script.Parent.getGroupCustomFormUrl)
local groupsFetch = require(script.Parent.groupsFetch)
local toCustomFormData = require(script.Parent.toCustomFormData)

return function(a1) -- Line: 14; upvalues: getGroupCustomFormUrl (val), groupsFetch (val), toCustomFormData (val)
    return (groupsFetch(getGroupCustomFormUrl.results(a1.entityId, a1.formId, a1.cfVertical), "GET")):andThen(function(a1_2)
        -- Line: 18
        -- upvalues: toCustomFormData (upval), a1 (val)
        return toCustomFormData(a1.formId, a1_2.responseBody, a1.current)
    end)
end