-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.Actions.PlayExperienceAction
-- Decompile time: 2.00 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local Foundation = require(Parent.Foundation)
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local GameJoinCardButtonAction = (require(GameJoinCard.Analytics.AnalyticsConstants)).GameJoinCardButtonAction
local useGameJoinCardAnalytics = require(GameJoinCard.Analytics.useGameJoinCardAnalytics)

require(script.Parent.Types)

local getTelemetryFields = require(script.Parent.getTelemetryFields)
local logGamePlayIntent = require(script.Parent.logGamePlayIntent)
local v1 = {}

v1[UserCtaAction.PlayExperience] = function(a1)
    -- Line: 20
    -- upvalues: UserCtaAction (val), ButtonVariant (val), InputSize (val), useGameJoinCardAnalytics (val)
    -- upvalues: GameJoinCardButtonAction (val), getTelemetryFields (val), logGamePlayIntent (val)
    local experience = a1.experience
    return {
        id = UserCtaAction.PlayExperience,
        variant = ButtonVariant.Emphasis,
        inputSize = InputSize.Medium,
        width = UDim.new(1, 0),
        isLoading = experience.isLoading,
        text = a1.localized[UserCtaAction.PlayExperience],
        onActivated = function()
            -- Line: 29
            -- upvalues: a1 (val), useGameJoinCardAnalytics (upval), GameJoinCardButtonAction (upval)
            -- upvalues: getTelemetryFields (upval), logGamePlayIntent (upval), experience (val)
            if a1.userId ~= "" then
                useGameJoinCardAnalytics.logGameJoinCardButtonEvent(GameJoinCardButtonAction.PlayExperience, getTelemetryFields(a1))
            end

            logGamePlayIntent(a1)
            experience.playExperience()
        end,
    }
end

return v1