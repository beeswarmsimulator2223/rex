-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageSessionRodux.PageSessionRodux.SetPageSessionTimestamp
-- Decompile time: 0.92 ms

local Parent = script:FindFirstAncestor("PageSessionRodux").Parent
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local makeActionCreator = (require(Parent.Rodux)).makeActionCreator
local mutedError = (require(Parent.Loggers)).mutedError

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 8; upvalues: AppPage (val), mutedError (val)
        if AppPage[a1] == nil then
            mutedError("SetPageSessionTimestamp action expects page to be a valid page type, %s is not in AppPage", a1)
        end

        return {page = a1, timestamp = tick()}
    end
)