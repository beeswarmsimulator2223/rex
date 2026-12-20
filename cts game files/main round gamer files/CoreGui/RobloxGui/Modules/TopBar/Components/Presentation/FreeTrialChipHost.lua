-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.FreeTrialChipHost
-- Decompile time: 0.70 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local FreeTrialChipHostView = require(script.Parent.FreeTrialChipHostView)
local useFreeTrialChipHostViewModel = require(script.Parent.useFreeTrialChipHostViewModel)

return function(a1)
    -- Line: 10
    -- upvalues: useFreeTrialChipHostViewModel (val), React (val), FreeTrialChipHostView (val)
    local v1 = useFreeTrialChipHostViewModel(a1)

    if v1 == nil then
        return nil
    end

    return (React.createElement(FreeTrialChipHostView, v1))
end