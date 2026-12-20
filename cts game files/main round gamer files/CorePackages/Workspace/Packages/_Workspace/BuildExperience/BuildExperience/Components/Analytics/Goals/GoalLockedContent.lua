-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Analytics.Goals.GoalLockedContent
-- Decompile time: 7.08 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Button = Foundation.Button
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize

require(BuildExperience.Analytics.Goals.GoalLockedActionId)
require(BuildExperience.Analytics.Goals.GoalTypes)

local useGoalLockedTelemetry = require(script.Parent.useGoalLockedTelemetry)

return function(a1)
    -- Line: 34
    -- upvalues: useLocalization (val), useGoalLockedTelemetry (val), React (val), Button (val), InputSize (val)
    -- upvalues: ButtonVariant (val), FillBehavior (val), View (val), Text (val)
    -- types: a1: table
    local v1 = a1.testId or "GoalLockedContent"
    local locked = a1.locked
    local actions = locked.actions
    local goalId = a1.goalId
    local universeId = a1.universeId

    local function getEligibleHandler(a1_2) -- Line: 41; upvalues: a1 (val)
        if a1_2 ~= nil and a1.actionHandlers ~= nil then
            local v1 = a1.actionHandlers[a1_2.id]

            if v1 ~= nil and v1.isEligible then
                return v1
            end

            return nil
        end

        return nil
    end

    local primary = nil
    local u47 = nil
    local secondary = nil
    local u49 = nil

    if actions ~= nil then
        local v2
        primary = actions.primary
        local primary_2 = actions.primary

        if primary_2 == nil then
            u47 = nil
        elseif a1.actionHandlers ~= nil then
            v2 = a1.actionHandlers[primary_2.id]
            u47 = if v2 == nil then nil else if not v2.isEligible then nil else v2
        else
            u47 = nil
        end

        secondary = actions.secondary
        local secondary_2 = actions.secondary

        if secondary_2 == nil then
            u49 = nil
        elseif a1.actionHandlers ~= nil then
            v2 = a1.actionHandlers[secondary_2.id]
            u49 = if v2 == nil then nil else if not v2.isEligible then nil else v2
        else
            u49 = nil
        end

        if u47 == nil then
            primary = secondary
            u47 = u49
            secondary = nil
            u49 = nil
        end
    end

    local v3 = {message = locked.messageKey}
    local id = nil
    local id_2 = nil

    if primary ~= nil and u47 ~= nil then
        v3.primary = primary.textKey
        id = primary.id
    end

    if secondary ~= nil and u49 ~= nil then
        v3.secondary = secondary.textKey
        id_2 = secondary.id
    end

    local v4 = useLocalization(v3)
    local u109 = useGoalLockedTelemetry(universeId, goalId, id, id_2)
    local v5 = {}

    if primary ~= nil and u47 ~= nil then
        v5.Primary = React.createElement(
            Button,
            {
                LayoutOrder = 1,
                text = v4.primary,
                size = InputSize.Small,
                variant = ButtonVariant.SoftEmphasis,
                fillBehavior = FillBehavior.Fill,
                width = UDim.new(1, 0),
                onActivated = function() -- Line: 86; upvalues: u109 (val), primary (ref), u47 (ref)
                    u109("primary", primary.id)
                    u47.onActivate()
                end,
                testId = ("%*.Primary"):format(v1),
            }
        )

        if secondary ~= nil and u49 ~= nil then
            v5.Secondary = React.createElement(
                Button,
                {
                    LayoutOrder = 2,
                    text = v4.secondary,
                    size = InputSize.Small,
                    variant = ButtonVariant.Standard,
                    fillBehavior = FillBehavior.Fill,
                    width = UDim.new(1, 0),
                    onActivated = function() -- Line: 101; upvalues: u109 (val), secondary (ref), u49 (ref)
                        u109("secondary", secondary.id)
                        u49.onActivate()
                    end,
                    testId = ("%*.Secondary"):format(v1),
                }
            )
        end
    end

    return (React.createElement(
        View,
        {tag = "col gap-medium size-full-0 auto-y", LayoutOrder = a1.layoutOrder, testId = v1},
        {
            Message = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    tag = "size-full-0 auto-y text-body-medium text-align-x-center content-default",
                    Text = v4.message,
                    testId = ("%*.Message"):format(v1),
                }
            ),
            Actions = if u47 == nil then
                nil
            else
                React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        tag = "row gap-small size-full-0 auto-y",
                        testId = ("%*.Actions"):format(v1),
                    },
                    v5
                ),
        }
    ))
end