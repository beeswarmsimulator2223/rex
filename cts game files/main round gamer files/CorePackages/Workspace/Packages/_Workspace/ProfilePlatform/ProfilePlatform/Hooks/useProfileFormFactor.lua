-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useProfileFormFactor
-- Decompile time: 2.67 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local FFlagAXEnableProfileTab = require(Parent.SharedFlags).FFlagAXEnableProfileTab
local FFlagEnableSplitPane = require(Parent.SharedFlags).FFlagEnableSplitPane
local SplitPaneStore = if not FFlagEnableSplitPane then
    nil
else
    require(Parent.SplitPane).SplitPaneStore
local useSignalState = require(Parent.SignalsReact).useSignalState
local Enums = require(ProfilePlatform.Common.Enums)

return function()
    -- Line: 21
    -- upvalues: useSelector (val), FFlagEnableSplitPane (val), useSignalState (val), SplitPaneStore (val)
    -- upvalues: useProfileWrapperContext (val), Enums (val), FFlagAXEnableProfileTab (val), React (val)
    -- upvalues: FormFactor (val)
    local u2 = useSelector(function(a1) -- Line: 22
        return a1.FormFactor
    end)
    local u10 = if not FFlagEnableSplitPane then
        false
    else
        useSignalState(SplitPaneStore.getStore().getIsSplitPaneActive)
    local v1 = useProfileWrapperContext()
    local v2 = v1.profileType == Enums.ProfileTypes.Community
    local v3 = v1.sourceInfo.source == Enums.Sources.HomepageAd
    local u43 = if not FFlagAXEnableProfileTab then nil else v1.forceFullView == true

    if not u43 then
        u43 = v2 and v3
    end

    return (React.useMemo(
        function() -- Line: 38; upvalues: u2 (val), FormFactor (upval), u10 (val), Enums (upval), u43 (val)
            if u2 ~= FormFactor.WIDE and not u10 then
                return {formFactor = Enums.ProfileFormFactor.PeekView, isFullView = u43}
            end

            return {formFactor = Enums.ProfileFormFactor.Wide, isFullView = u43}
        end,
        {u2, u43, u10}
    ))
end