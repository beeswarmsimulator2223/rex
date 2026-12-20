-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useEnhancedAvatarHeadsFtux
-- Decompile time: 4.10 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local React = require(Parent.React)
local Navigation = require(Parent.Navigation)
local SafeAppStorageService = require(AvatarExperienceCommon.Lib.SafeAppStorageService)
local AvatarExperienceNavigation = require(Parent.AvatarExperienceNavigation)
local AvatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local useNavigation = Navigation.useNavigation
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useIsSpatial = require(Parent.Responsive).useIsSpatial
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXEnhancedAvatarHeadsFtuxUseMemStorage = AvatarExperienceFlags.FFlagAXEnhancedAvatarHeadsFtuxUseMemStorage
local FIntAXEnhancedAvatarHeadsFtuxDelay = AvatarExperienceFlags.FIntAXEnhancedAvatarHeadsFtuxDelay

local function u40(a1) -- Line: 25
    return a1.ScreenSize
end

return function()
    -- Line: 29
    -- upvalues: useNavigation (val), useAvatarRoute (val), useSelector (val), u40 (val), React (val)
    -- upvalues: SafeAppStorageService (val), FFlagAXEnhancedAvatarHeadsFtuxUseMemStorage (val), useIsSpatial (val)
    -- upvalues: AvatarScreen (val), FIntAXEnhancedAvatarHeadsFtuxDelay (val)
    local u1 = useNavigation()
    local u3 = useAvatarRoute()
    local u6 = useSelector(u40)
    local v1 = {u3}
    local u12 = React.useMemo(
        function() -- Line: 34; upvalues: u3 (val)
            return u3 and u3.opaque and u3.opaque.name
        end,
        v1
    )
    local u17 = React.useCallback(
        function()
            -- Line: 38
            -- upvalues: SafeAppStorageService (upval), FFlagAXEnhancedAvatarHeadsFtuxUseMemStorage (upval)
            return SafeAppStorageService.getItem("AXEnhancedAvatarHeadsFtux", FFlagAXEnhancedAvatarHeadsFtuxUseMemStorage)
        end,
        {}
    )
    local u22 = React.useCallback(
        function()
            -- Line: 42
            -- upvalues: SafeAppStorageService (upval), FFlagAXEnhancedAvatarHeadsFtuxUseMemStorage (upval)
            SafeAppStorageService.setItem("AXEnhancedAvatarHeadsFtux", "true", FFlagAXEnhancedAvatarHeadsFtuxUseMemStorage)
            SafeAppStorageService.flush()
        end,
        {}
    )
    local u24 = useIsSpatial()
    local v2 = {u17, u22, u12, u6, u1, u24}

    React.useEffect(
        function()
            -- Line: 50
            -- upvalues: u24 (val), u17 (val), u12 (val), AvatarScreen (upval)
            -- upvalues: FIntAXEnhancedAvatarHeadsFtuxDelay (upval), u1 (val), u6 (val), u22 (val)
            if u24 or u17() == "true" or u12 ~= AvatarScreen.AvatarEditor then
                return
            end

            local u10 = task.delay(
                FIntAXEnhancedAvatarHeadsFtuxDelay / 1000,
                function() -- Line: 65; upvalues: u1 (upval), AvatarScreen (upval), u6 (upval), u22 (upval)
                    u1.navigate(
                        AvatarScreen.EnhancedAvatarHeadsFtuxPrompt,
                        {
                            screenSize = u6,
                            onConfirm = function() -- Line: 68; upvalues: u22 (upval)
                                u22()
                            end,
                        }
                    )
                end
            )

            return function() -- Line: 74; upvalues: u10 (val)
                if u10 then
                    task.cancel(u10)
                end
            end
        end,
        v2
    )
end