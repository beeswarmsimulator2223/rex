-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Hooks.useBackgroundStyle
-- Decompile time: 2.21 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetSideSheetConfigStore = require(InExperienceSideSheet.Stores.GetSideSheetConfigStore)
local useTokens = Foundation.Hooks.useTokens

local function getBackgroundTransparency(a1) -- Line: 12; upvalues: GetSideSheetConfigStore (val)
    return GetSideSheetConfigStore(a1).getBackgroundTransparency(a1)
end

return function()
    -- Line: 16
    -- upvalues: useTokens (val), SignalsReact (val), getBackgroundTransparency (val), React (val)
    local u1 = useTokens()
    local u5 = SignalsReact.useSignalBinding(getBackgroundTransparency)

    return (React.useMemo(
        function() -- Line: 20; upvalues: u5 (val), u1 (val)
            return u5:map(function(a1) -- Line: 21; upvalues: u1 (upval)
                return {
                    Color3 = u1.Color.OverMedia.OverMedia_0.Color3,
                    Transparency = a1,
                }
            end)
        end,
        {u1.Color.OverMedia.OverMedia_0.Color3}
    ))
end