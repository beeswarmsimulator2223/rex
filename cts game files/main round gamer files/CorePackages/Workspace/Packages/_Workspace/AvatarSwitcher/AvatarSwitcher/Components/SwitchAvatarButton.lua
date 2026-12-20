-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.SwitchAvatarButton
-- Decompile time: 9.63 ms

local SessionService = game:GetService("SessionService")
local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local ButtonSize = Foundation.Enums.ButtonSize
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SignalsReact = require(Parent.SignalsReact)
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local addUnifiedEventLogging = AvatarExperienceAnalytics.addUnifiedEventLogging
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local getAvatarSwitcherStore = require(AvatarSwitcher.Stores.getAvatarSwitcherStore)
local getTimeoutStatusStore = (require(Parent.AvatarExperienceCommon)).Stores.getTimeoutStatusStore

return function(a1)
    -- Line: 29
    -- upvalues: SignalsReact (val), getAvatarSwitcherStore (val), getTimeoutStatusStore (val), useLocalization (val)
    -- upvalues: React (val), addUnifiedEventLogging (val), UnifiedEventLogEnums (val), UnifiedLoggingSurface (val)
    -- upvalues: SessionService (val), Foundation (val), ButtonSize (val), ButtonVariant (val), FillBehavior (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalState(getAvatarSwitcherStore)
    local v2 = SignalsReact.useSignalState(v1.getIsSwitching)
    local v3 = SignalsReact.useSignalState(v1.getSelectedOutfitId)
    local v4 = SignalsReact.useSignalState(v1.getSelectedOutfitDetails)
    local v5 = SignalsReact.useSignalState((getTimeoutStatusStore()).getIsTimedOut)
    local v6 = useLocalization({buttonText = "Feature.AvatarSwitcher.Action.Continue"})
    local v7 = false

    if v3 ~= nil then
        v7 = v4 == nil
    end

    local v8 = v2 or v7
    local v9 = v8

    if not v9 then
        v9 = true

        if v3 ~= nil then
            v9 = v5
        end
    end

    local u40 = React.useRef(nil)
    React.useEffect(
        function()
            -- Line: 47
            -- upvalues: addUnifiedEventLogging (upval), u40 (val), UnifiedEventLogEnums (upval)
            -- upvalues: UnifiedLoggingSurface (upval), SessionService (upval)
            task.delay(
                0,
                function()
                    -- Line: 50
                    -- upvalues: addUnifiedEventLogging (upval), u40 (upval), UnifiedEventLogEnums (upval)
                    -- upvalues: UnifiedLoggingSurface (upval), SessionService (upval)
                    addUnifiedEventLogging(
                        u40,
                        {
                            elementName = "SWITCH_AVATAR_BUTTON",
                            action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
                            surface = UnifiedLoggingSurface.IN_EXPERIENCE_AVATAR_SWITCHER,
                        },
                        {sessionTagName = SessionService:GetSessionTag("level2a")}
                    )
                end
            )
        end,
        {}
    )

    local createElement = React.createElement
    local Button = Foundation.Button
    local v10 = {text = v6.buttonText, size = ButtonSize.Small}
    local Standard = if not v9 then ButtonVariant.Emphasis else ButtonVariant.Standard
    v10.variant = Standard
    v10.fillBehavior = FillBehavior.Fill
    v10.onActivated = a1.onActivated
    v10.isLoading = v8
    v10.isDisabled = v9
    v10.ref = u40

    return (createElement(Button, v10))
end