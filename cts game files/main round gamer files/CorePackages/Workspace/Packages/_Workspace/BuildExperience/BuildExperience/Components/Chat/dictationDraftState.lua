-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.dictationDraftState
-- Decompile time: 0.79 ms

local u4 = setmetatable(
    {},
    {__mode = "k"}
)
return {
    create = function() -- Line: 14
        return {dictatedCharCount = 0, dictationCount = 0, dictatedMs = 0}
    end,
    get = function(a1) -- Line: 22; upvalues: u4 (val)
        local v1 = u4[a1]

        if v1 == nil then
            u4[a1] = {dictatedCharCount = 0, dictationCount = 0, dictatedMs = 0}
        end

        return v1
    end,
}