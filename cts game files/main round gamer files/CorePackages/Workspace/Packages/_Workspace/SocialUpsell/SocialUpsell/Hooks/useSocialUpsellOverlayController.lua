-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialUpsell.SocialUpsell.Hooks.useSocialUpsellOverlayController
-- Decompile time: 5.77 ms

local SocialUpsell = script:FindFirstAncestor("SocialUpsell")
local Parent = SocialUpsell.Parent
local React = require(Parent.React)
local CentralOverlay = require(Parent.CentralOverlay)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local FFlagEnableAEGIS2CommsFAEUpsell = require(Parent.SharedFlags).FFlagEnableAEGIS2CommsFAEUpsell
local CentralOverlayType = RobloxAppEnums.CentralOverlayType
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay

require(SocialUpsell.Enum.SocialUpsellType)

local getOverlayStore = require(SocialUpsell.Store.getOverlayStore)
local Constants = require(SocialUpsell.Constants)
local Cryo = require(Parent.Cryo)
local u48 = nil

if FFlagEnableAEGIS2CommsFAEUpsell then
    u48 = getOverlayStore(false)
end

return function(a1)
    -- Line: 32
    -- upvalues: useDispatch (val), React (val), FFlagEnableAEGIS2CommsFAEUpsell (val), u48 (ref), Constants (val)
    -- upvalues: Cryo (val), SetCentralOverlay (val), CentralOverlayType (val), CloseCentralOverlay (val)
    -- types: a1: boolean
    local u2 = useDispatch()
    local v1 = {a1}
    local u8 = React.useCallback(
        function(a1_2, a2)
            -- Line: 35
            -- upvalues: a1 (val), FFlagEnableAEGIS2CommsFAEUpsell (upval), u48 (upval), Constants (upval), Cryo (upval)
            -- upvalues: u2 (val), SetCentralOverlay (upval), CentralOverlayType (upval)
            if not a1 then
                u2(
                    SetCentralOverlay(
                        CentralOverlayType.SocialUpsellOverlay,
                        {upsellType = a1_2, data = a2}
                    )
                )
                return
            end

            if FFlagEnableAEGIS2CommsFAEUpsell and u48 then
                u48.setCurrentOverlay(
                    Constants.OVERLAY_TYPES.SocialUpsell,
                    {
                        upsellType = a1_2,
                        data = Cryo.Dictionary.join(
                            a2,
                            {isInExperience = a1}
                        ),
                    }
                )
            end
        end,
        v1
    )
    local v2 = {a1}
    local u14 = React.useCallback(
        function()
            -- Line: 53
            -- upvalues: a1 (val), FFlagEnableAEGIS2CommsFAEUpsell (upval), u48 (upval), u2 (val)
            -- upvalues: CloseCentralOverlay (upval)
            if not a1 then
                u2(CloseCentralOverlay())
                return
            end

            if FFlagEnableAEGIS2CommsFAEUpsell and u48 then
                u48.dismissCurrentOverlay()
            end
        end,
        v2
    )

    return React.useMemo(
        function() -- Line: 63; upvalues: u8 (val), u14 (val)
            return {openSocialOverlay = u8, closeSocialOverlay = u14}
        end,
        {u8, u14}
    )
end