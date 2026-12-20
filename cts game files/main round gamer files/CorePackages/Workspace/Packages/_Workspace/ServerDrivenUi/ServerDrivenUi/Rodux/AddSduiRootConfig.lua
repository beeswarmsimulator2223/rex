-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Rodux.AddSduiRootConfig
-- Decompile time: 1.01 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local makeActionCreator = (require(Parent.Rodux)).makeActionCreator

require(Parent.SduiCoreSystem)

return makeActionCreator(
    script.Name,
    function(a1, a2, a3, a4, a5) -- Line: 15; types: a1: string, a3: number, a4: table?, a5: string?
        return {
            page = a1,
            rootConfig = a2,
            dataUpdatedTimestamp = a3,
            expectedSduiFeedItems = a4,
            customFeedStoreKey = a5,
        }
    end
)