-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.Actions.UnlockExperienceAction
-- Decompile time: 1.48 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local InputSize = Foundation.Enums.InputSize
local AgeCheckUpsellCTA = require(GameJoinCard.Components.AgeCheckUpsellCTA)
local GameJoinCardButtonAction = (require(GameJoinCard.Analytics.AnalyticsConstants)).GameJoinCardButtonAction
local useGameJoinCardAnalytics = require(GameJoinCard.Analytics.useGameJoinCardAnalytics)

require(script.Parent.Types)

local getTelemetryFields = require(script.Parent.getTelemetryFields)
local v1 = {}

v1[UserCtaAction.UnlockExperience] = function(a1)
    -- Line: 18
    -- upvalues: UserCtaAction (val), InputSize (val), React (val), AgeCheckUpsellCTA (val)
    -- upvalues: useGameJoinCardAnalytics (val), GameJoinCardButtonAction (val), getTelemetryFields (val)
    return {
        keepOpenOnActivate = true,
        id = UserCtaAction.UnlockExperience,
        inputSize = InputSize.Medium,
        width = UDim.new(1, 0),
        text = a1.localized[UserCtaAction.UnlockExperience],
        render = function(a1, a2) -- Line: 27; upvalues: React (upval), AgeCheckUpsellCTA (upval)
            return React.createElement(
                AgeCheckUpsellCTA,
                {
                    onUnlockPressed = a1.onActivated,
                    LayoutOrder = a2,
                    focusRef = a1.focusRef,
                }
            )
        end,
        onActivated = function()
            -- Line: 34
            -- upvalues: useGameJoinCardAnalytics (upval), GameJoinCardButtonAction (upval), getTelemetryFields (upval)
            -- upvalues: a1 (val)
            useGameJoinCardAnalytics.logGameJoinCardButtonEvent(GameJoinCardButtonAction.AgeCheckUnlock, getTelemetryFields(a1))
            a1.joinAgeCheckUpsellFlow()
        end,
    }
end

return v1