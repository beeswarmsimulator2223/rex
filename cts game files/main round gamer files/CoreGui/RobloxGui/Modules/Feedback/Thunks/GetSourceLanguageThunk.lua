-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Feedback.Thunks.GetSourceLanguageThunk
-- Decompile time: 0.96 ms

local CorePackages = game:GetService("CorePackages")
local PerformFetch = require(CorePackages.Workspace.Packages.Http).PerformFetch
local Parent = script.Parent.Parent
local GetExperienceSourceLanguage = require(Parent.Network.GetExperienceSourceLanguage)
local SetSourceLanguageName = require(Parent.Actions.SetSourceLanguageName)

return function()
    -- Line: 16
    -- upvalues: PerformFetch (val), GetExperienceSourceLanguage (val), SetSourceLanguageName (val)
    return PerformFetch.Single(
        "GetExperienceSourceLanguage",
        function(a1) -- Line: 17; upvalues: GetExperienceSourceLanguage (upval), SetSourceLanguageName (upval)
            return (GetExperienceSourceLanguage()):andThen(function(a1_2)
                -- Line: 18
                -- upvalues: a1 (val), SetSourceLanguageName (upval)
                a1:dispatch((SetSourceLanguageName(a1_2)))
            end)
        end
    )
end