-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.Components.AutoTranslateBadge
-- Decompile time: 9.52 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Badge = Foundation.Badge
local View = Foundation.View
local BadgeVariant = Foundation.Enums.BadgeVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconPosition = Foundation.Enums.IconPosition
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SignalsReact = require(Parent.SignalsReact)
local getLoadingScreenStore = require(ProgressLoading.Stores.getLoadingScreenStore)
local LoadingScreenTelemetry = require(ProgressLoading.LoadingScreenTelemetry)

return function(a1)
    -- Line: 27
    -- upvalues: useLocalization (val), React (val), getLoadingScreenStore (val), SignalsReact (val)
    -- upvalues: LoadingScreenTelemetry (val), View (val), Badge (val), BadgeVariant (val), IconName (val)
    -- upvalues: IconSize (val), IconPosition (val)
    -- types: a1: table
    local universeId = a1.universeId
    local v1 = useLocalization({autoTranslate = "CoreScripts.TopBar.LoadingScreen.AutoTranslate"})
    local v2 = {universeId, getLoadingScreenStore}
    local v3 = SignalsReact.useSignalState(
        (React.useCallback(
            function(a1) -- Line: 33; upvalues: getLoadingScreenStore (upval), universeId (val)
                local v1 = getLoadingScreenStore(a1).getAndFetchPlayerLocalizationChoice((tostring(universeId))).data(a1)

                if v1 then
                    return v1.IsPlayerChoiceEnabled
                end

                return nil
            end,
            v2
        ))
    )
    local u19 = React.useRef(v3)
    u19.current = v3

    React.useEffect(
        function() -- Line: 43; upvalues: u19 (val), LoadingScreenTelemetry (upval)
            return function() -- Line: 44; upvalues: u19 (upval), LoadingScreenTelemetry (upval)
                if u19.current == nil then
                    LoadingScreenTelemetry.countPlayerLocalizationChoiceNotReady()
                end
            end
        end,
        {}
    )

    if not v3 then
        return nil
    end

    return React.createElement(
        View,
        {
            tag = "auto-xy padding-y-xlarge",
            testId = "--auto-translate-badge",
            GroupTransparency = a1.transparencyBinding,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = a1.positionBinding:map(function(a1) -- Line: 60; types: a1: userdata
                return UDim2.new(0.5, 0, 0.5, a1.Y / 2)
            end),
            Size = UDim2.fromScale(0, 0),
        },
        {
            Badge = React.createElement(
                Badge,
                {
                    text = v1.autoTranslate,
                    variant = BadgeVariant.OverMedia,
                    icon = {
                        name = IconName.LanguageCharacters,
                        size = IconSize.XSmall,
                        position = IconPosition.Left,
                    },
                }
            ),
        }
    )
end