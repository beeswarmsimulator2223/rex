-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.Hooks.useOpenInformationPopover
-- Decompile time: 1.97 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useNavigation = (require(Parent.Navigation)).useNavigation
local AvatarScreen = require(Parent.AvatarExperienceNavigation).Enums.AvatarScreen
local OpenInfoPeekView = (require(Parent.DiscoveryRouting)).OpenInfoPeekView
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useIsSpatial = (require(Parent.Responsive)).useIsSpatial

return function(a1, a2)
    -- Line: 41
    -- upvalues: useDispatch (val), useNavigation (val), useIsSpatial (val), useLocalization (val), React (val)
    -- upvalues: AvatarScreen (val), OpenInfoPeekView (val)
    -- types: a1: string?, a2: string?
    local u3 = useDispatch()
    local u5 = useNavigation()
    local u7 = useIsSpatial()
    local u10 = useLocalization({gotIt = "Feature.Avatar.Action.GotIt"})
    local useCallback = React.useCallback
    local v1 = {a1, a2, u10.gotIt, u3, u5, u7}
    local v2 = useCallback(
        function()
            -- Line: 52
            -- upvalues: u7 (val), u5 (val), AvatarScreen (upval), a1 (val), a2 (val), u10 (val), u3 (val)
            -- upvalues: OpenInfoPeekView (upval)
            if u7 then
                u5.navigate(
                    AvatarScreen.GenericPrompt,
                    {titleText = a1, bodyText = a2, buttonText = u10.gotIt}
                )
                return
            end

            u3(OpenInfoPeekView(a1 or "", a2 or ""))
        end,
        v1
    )

    if a2 ~= nil and a2 ~= "" then
        return v2
    end

    return nil
end