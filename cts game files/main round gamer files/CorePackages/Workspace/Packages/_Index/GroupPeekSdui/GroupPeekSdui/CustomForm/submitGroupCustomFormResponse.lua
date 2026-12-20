-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GroupPeekSdui.GroupPeekSdui.CustomForm.submitGroupCustomFormResponse
-- Decompile time: 2.57 ms

local Parent = script:FindFirstAncestor("GroupPeekSdui").Parent
local HttpService = game:GetService("HttpService")
local Http = require(Parent.Http)
local Promise = require(Parent.Promise)

require(Parent.CustomForms)

local getGroupCustomFormUrl = require(script.Parent.getGroupCustomFormUrl)
local groupsFetch = require(script.Parent.groupsFetch)

return function(a1)
    -- Line: 16
    -- upvalues: groupsFetch (val), getGroupCustomFormUrl (val), HttpService (val), Http (val), Promise (val)
    local fieldId
    local v1 = {}
    local v2 = nil
    local v3 = nil
    local v4 = a1

    for i, j in a1.answers, v2, v3 do
        fieldId = j.fieldId
        v1[fieldId] = if j.fieldType ~= "Radio" then
            {multiChoiceOptionIds = j.optionIds}
        else
            {choiceOptionId = j.optionIds[1]}
    end

    return (groupsFetch(
        getGroupCustomFormUrl.responses(v4.entityId, v4.formId),
        "POST",
        {
            postBody = HttpService:JSONEncode({responseSpecs = {values = v1}, cfVertical = v4.cfVertical}),
        }
    )):andThen(
        function() -- Line: 29
            return nil
        end,
        function(a1) -- Line: 31; upvalues: Http (upval), Promise (upval)
            if type(a1) == "table" and a1.StatusCode == Http.StatusCodes.CONFLICT then
                return nil
            end

            return Promise.reject(a1)
        end
    )
end