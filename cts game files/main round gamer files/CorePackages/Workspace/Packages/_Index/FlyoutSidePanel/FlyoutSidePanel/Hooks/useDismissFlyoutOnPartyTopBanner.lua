-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.useDismissFlyoutOnPartyTopBanner
-- Decompile time: 1.23 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSetDrawerVisible = require(Parent.Drawer).Hooks.useSetDrawerVisible
local GetDrawerVisibleStore = require(Parent.Drawer).Stores.GetDrawerVisibleStore
local FFlagUseSignalsForAppTopBanner = require(Parent.SharedFlags).FFlagUseSignalsForAppTopBanner
local useSignalState = if not FFlagUseSignalsForAppTopBanner then
    nil
else
    require(Parent.SignalsReact).useSignalState
local GetAppTopBannerStore = if not FFlagUseSignalsForAppTopBanner then
    nil
else
    require(Parent.AppTopBanner).GetAppTopBannerStore

return function()
    -- Line: 18
    -- upvalues: useSetDrawerVisible (val), FFlagUseSignalsForAppTopBanner (val), useSignalState (val)
    -- upvalues: GetAppTopBannerStore (val), useSelector (val), React (val), GetDrawerVisibleStore (val)
    local u1 = useSetDrawerVisible()
    local u11 = if not FFlagUseSignalsForAppTopBanner then
        useSelector(function(a1) -- Line: 23
            if a1.AppTopBanner then
                return a1.AppTopBanner.expanded
            end

            return false
        end)
    else
        useSignalState(GetAppTopBannerStore(false).getExpanded)
    local u16 = React.useRef(u11)
    local v1 = {u11, u1}

    React.useEffect(
        function() -- Line: 29; upvalues: GetDrawerVisibleStore (upval), u16 (val), u11 (val), u1 (val)
            if GetDrawerVisibleStore(false).getDrawerVisible() and u16.current and not u11 then
                u1(false)
            end

            u16.current = u11
        end,
        v1
    )
end