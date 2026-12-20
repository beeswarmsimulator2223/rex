-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.Actions.ViewProfileAction
-- Decompile time: 4.47 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local SharedFlags = require(Parent.SharedFlags)
local UserCtaAction = require(Parent.UserCtaCommon).Enums.UserCtaAction
local Text = Foundation.Text
local View = Foundation.View
local ControlState = Foundation.Enums.ControlState
local InputSize = Foundation.Enums.InputSize
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local useTokens = Foundation.Hooks.useTokens
local AppPage = RobloxAppEnums.AppPage
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane
local FFlagSocialCarouselBuildPresence = SharedFlags.FFlagSocialCarouselBuildPresence
local FFlagLuaAppAddTestIdsForArrow = SharedFlags.FFlagLuaAppAddTestIdsForArrow
local AnalyticsConstants = require(GameJoinCard.Analytics.AnalyticsConstants)
local GameJoinCardButtonAction = AnalyticsConstants.GameJoinCardButtonAction
local viewProfileSourceValues = AnalyticsConstants.viewProfileSourceValues
local useGameJoinCardAnalytics = require(GameJoinCard.Analytics.useGameJoinCardAnalytics)

require(script.Parent.Types)

local getTelemetryFields = require(script.Parent.getTelemetryFields)
local ViewProfileLink = require(script.Parent.ViewProfileLink)

local function ViewProfileLink_2(a1)
    -- Line: 36
    -- upvalues: useTokens (val), React (val), ControlState (val), View (val), StateLayerAffordance (val), Text (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2, u7 = React.useState(false)
    local v3 = React.useCallback(
        function(a1) -- Line: 39; upvalues: u7 (val), ControlState (upval)
            u7(a1 == ControlState.Hover)
        end,
        {}
    )
    local createElement = React.createElement
    local v4 = {
        Name = "ViewProfileButton",
        tag = "row align-x-center align-y-center",
        Size = UDim2.new(1, 0, 0, v1.Size.Size_600),
        onActivated = a1.onActivated,
        onStateChanged = v3,
        stateLayer = {affordance = StateLayerAffordance.None},
        LayoutOrder = a1.LayoutOrder,
        testId = a1.testId,
    }
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {RichText = true, tag = "auto-xy text-title-medium text-align-x-center content-emphasis"}
    local text_2 = if not v2 then a1.text else ("<u>%*</u>"):format(a1.text)
    v6.Text = text_2
    v5.Label = createElement_2(Text, v6)

    return createElement(View, v4, v5)
end

local v1 = {}

v1[UserCtaAction.ViewProfile] = function(a1)
    -- Line: 62
    -- upvalues: UserCtaAction (val), InputSize (val), React (val), FFlagSocialCarouselBuildPresence (val)
    -- upvalues: ViewProfileLink (val), ViewProfileLink_2 (val), viewProfileSourceValues (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), getTelemetryFields (val), useGameJoinCardAnalytics (val)
    -- upvalues: GameJoinCardButtonAction (val), FFlagEnableSplitPane (val), AppPage (val)
    return {
        id = UserCtaAction.ViewProfile,
        inputSize = InputSize.Medium,
        width = UDim.new(1, 0),
        text = a1.localized[UserCtaAction.ViewProfile],
        render = function(a1, a2)
            -- Line: 68
            -- upvalues: React (upval), FFlagSocialCarouselBuildPresence (upval), ViewProfileLink (upval)
            -- upvalues: ViewProfileLink_2 (upval), viewProfileSourceValues (upval)
            -- upvalues: FFlagLuaAppAddTestIdsForArrow (upval)
            return React.createElement(
                if not FFlagSocialCarouselBuildPresence then ViewProfileLink_2 else ViewProfileLink,
                {
                    text = a1.text,
                    onActivated = function() -- Line: 73; upvalues: a1 (val), viewProfileSourceValues (upval)
                        a1.onActivated(viewProfileSourceValues.ViewProfileButton)
                    end,
                    LayoutOrder = a2,
                    testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--game-join-card-action-ViewProfile",
                }
            )
        end,
        onActivated = function(a1_2)
            -- Line: 82
            -- upvalues: viewProfileSourceValues (upval), a1 (val), getTelemetryFields (upval)
            -- upvalues: useGameJoinCardAnalytics (upval), GameJoinCardButtonAction (upval)
            -- upvalues: FFlagEnableSplitPane (upval), AppPage (upval)
            local ViewProfileButton = a1_2 or viewProfileSourceValues.ViewProfileButton

            if a1.userId ~= "" then
                local v1 = getTelemetryFields(a1)

                if ViewProfileButton == viewProfileSourceValues.UserTile then
                    useGameJoinCardAnalytics.logGameJoinCardButtonEvent(GameJoinCardButtonAction.OpenProfileFromUserTile, v1)
                elseif ViewProfileButton == viewProfileSourceValues.ViewProfileButton then
                    useGameJoinCardAnalytics.logGameJoinCardButtonEvent(GameJoinCardButtonAction.OpenProfileFromViewProfile, v1)
                end
            end

            ;(if not FFlagEnableSplitPane then a1.navigation.navigate else a1.navigation.push)(
                AppPage.ProfilePlatform,
                {detail = a1.userId}
            )
        end,
    }
end

return v1