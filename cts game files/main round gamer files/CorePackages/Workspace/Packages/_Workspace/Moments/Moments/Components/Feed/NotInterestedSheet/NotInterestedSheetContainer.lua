-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.NotInterestedSheet.NotInterestedSheetContainer
-- Decompile time: 1.31 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local React = require(Parent.React)
local NotInterestedSheetView = require(script.Parent.NotInterestedSheetView)
local useNotInterestedSheetViewModel = require(script.Parent.useNotInterestedSheetViewModel)

return React.memo(function(a1)
    -- Line: 12
    -- upvalues: useNotInterestedSheetViewModel (val), React (val), NotInterestedSheetView (val)
    local v1 = useNotInterestedSheetViewModel(a1)

    if v1 ~= nil then
        return (React.createElement(NotInterestedSheetView, v1))
    end

    return nil
end)