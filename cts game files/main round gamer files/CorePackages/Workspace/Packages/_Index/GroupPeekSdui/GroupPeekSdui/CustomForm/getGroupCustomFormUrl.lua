-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui.CustomForm.getGroupCustomFormUrl
-- Decompile time: 0.65 ms

local Parent = script:FindFirstAncestor("GroupPeekSdui").Parent
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local Url = require(Parent.Http).Url
local u18 = UrlBuilder.new({
    path = "v1/groups/{groupId}/forms/{formId}/results",
    base = Url.GROUPS_URL,
    query = {cfVertical = "{cfVertical}"},
})
local u22 = UrlBuilder.new({path = "v1/groups/{groupId}/forms/{formId}/responses", base = Url.GROUPS_URL})

return {
    results = function(a1, a2, a3) -- Line: 18; upvalues: u18 (val); types: a1: string, a2: string, a3: string
        return u18({groupId = a1, formId = a2, cfVertical = a3})
    end,
    responses = function(a1, a2) -- Line: 22; upvalues: u22 (val); types: a1: string, a2: string
        return u22({groupId = a1, formId = a2})
    end,
}