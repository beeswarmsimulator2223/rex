-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.localToolOverlay
-- Decompile time: 6.25 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local Signals = require(Parent.Signals)

require(script.Parent.chatTypes)

return function() -- Line: 45; upvalues: Signals (val)
    local u7, u8 = Signals.createSignal({
        submittedToolCallIds = {},
        askUserByToolCallId = {},
        planByToolCallId = {},
        devProductByToolCallId = {},
    })
    local u18, u19 = Signals.createSignal({
        onAnswerSelectedByToolCallId = {},
        onAnswerConfirmedByToolCallId = {},
        onAnswerBackByToolCallId = {},
        onPlanAcceptedByToolCallId = {},
        onDevProductApprovedByToolCallId = {},
        onDevProductRejectedByToolCallId = {},
    })

    local function updateOptimistic(a1) -- Line: 61; upvalues: u7 (val), u8 (val); types: a1: function
        local v1 = u7(false)
        local v2 = {
            submittedToolCallIds = table.clone(v1.submittedToolCallIds),
            askUserByToolCallId = table.clone(v1.askUserByToolCallId),
            planByToolCallId = table.clone(v1.planByToolCallId),
            devProductByToolCallId = table.clone(v1.devProductByToolCallId),
        }

        a1(v2)
        u8(v2)
    end

    local function updateActions(a1) -- Line: 73; upvalues: u18 (val), u19 (val); types: a1: function
        local v1 = u18(false)
        local v2 = {
            onAnswerSelectedByToolCallId = table.clone(v1.onAnswerSelectedByToolCallId),
            onAnswerConfirmedByToolCallId = table.clone(v1.onAnswerConfirmedByToolCallId),
            onAnswerBackByToolCallId = table.clone(v1.onAnswerBackByToolCallId),
            onPlanAcceptedByToolCallId = table.clone(v1.onPlanAcceptedByToolCallId),
            onDevProductApprovedByToolCallId = table.clone(v1.onDevProductApprovedByToolCallId),
            onDevProductRejectedByToolCallId = table.clone(v1.onDevProductRejectedByToolCallId),
        }

        a1(v2)
        u19(v2)
    end

    return {
        getOptimisticLocalTools = u7,
        getLocalToolActions = u18,
        markSubmitted = function(a1) -- Line: 90; upvalues: updateOptimistic (val)
            updateOptimistic(function(a1_2) -- Line: 91; upvalues: a1 (val)
                a1_2.submittedToolCallIds[a1] = true
            end)
        end,
        clearSubmitted = function(a1) -- Line: 95; upvalues: updateOptimistic (val)
            updateOptimistic(function(a1_2) -- Line: 96; upvalues: a1 (val)
                a1_2.submittedToolCallIds[a1] = nil
            end)
        end,
        setAskUserTool = function(a1) -- Line: 100; upvalues: updateOptimistic (val)
            updateOptimistic(function(a1_2) -- Line: 101; upvalues: a1 (val)
                a1_2.askUserByToolCallId[a1.toolCallId] = a1
            end)
        end,
        removeAskUserTool = function(a1) -- Line: 105; upvalues: updateOptimistic (val)
            updateOptimistic(function(a1_2) -- Line: 106; upvalues: a1 (val)
                a1_2.askUserByToolCallId[a1] = nil
            end)
        end,
        setPlanTool = function(a1) -- Line: 110; upvalues: updateOptimistic (val)
            updateOptimistic(function(a1_2) -- Line: 111; upvalues: a1 (val)
                a1_2.planByToolCallId[a1.toolCallId] = a1
            end)
        end,
        removePlanTool = function(a1) -- Line: 115; upvalues: updateOptimistic (val)
            updateOptimistic(function(a1_2) -- Line: 116; upvalues: a1 (val)
                a1_2.planByToolCallId[a1] = nil
            end)
        end,
        setAnswerAction = function(a1, a2, a3, a4) -- Line: 120; upvalues: updateActions (val)
            updateActions(function(a1_2) -- Line: 121; upvalues: a1 (val), a2 (val), a3 (val), a4 (val)
                a1_2.onAnswerSelectedByToolCallId[a1] = a2

                if a3 == nil then
                    a1_2.onAnswerConfirmedByToolCallId[a1] = nil
                else
                    a1_2.onAnswerConfirmedByToolCallId[a1] = a3
                end

                if a4 ~= nil then
                    a1_2.onAnswerBackByToolCallId[a1] = a4
                    return
                end

                a1_2.onAnswerBackByToolCallId[a1] = nil
            end)
        end,
        removeAnswerAction = function(a1) -- Line: 135; upvalues: updateActions (val)
            updateActions(function(a1_2) -- Line: 136; upvalues: a1 (val)
                a1_2.onAnswerSelectedByToolCallId[a1] = nil
                a1_2.onAnswerConfirmedByToolCallId[a1] = nil
                a1_2.onAnswerBackByToolCallId[a1] = nil
            end)
        end,
        setPlanAction = function(a1, a2) -- Line: 142; upvalues: updateActions (val)
            updateActions(function(a1_2) -- Line: 143; upvalues: a1 (val), a2 (val)
                a1_2.onPlanAcceptedByToolCallId[a1] = a2
            end)
        end,
        removePlanAction = function(a1) -- Line: 147; upvalues: updateActions (val)
            updateActions(function(a1_2) -- Line: 148; upvalues: a1 (val)
                a1_2.onPlanAcceptedByToolCallId[a1] = nil
            end)
        end,
        setDevProductTool = function(a1) -- Line: 152; upvalues: updateOptimistic (val)
            updateOptimistic(function(a1_2) -- Line: 153; upvalues: a1 (val)
                a1_2.devProductByToolCallId[a1.toolCallId] = a1
            end)
        end,
        removeDevProductTool = function(a1) -- Line: 157; upvalues: updateOptimistic (val)
            updateOptimistic(function(a1_2) -- Line: 158; upvalues: a1 (val)
                a1_2.devProductByToolCallId[a1] = nil
            end)
        end,
        setDevProductAction = function(a1, a2, a3) -- Line: 162; upvalues: updateActions (val)
            updateActions(function(a1_2) -- Line: 163; upvalues: a1 (val), a2 (val), a3 (val)
                a1_2.onDevProductApprovedByToolCallId[a1] = a2
                a1_2.onDevProductRejectedByToolCallId[a1] = a3
            end)
        end,
        removeDevProductAction = function(a1) -- Line: 168; upvalues: updateActions (val)
            updateActions(function(a1_2) -- Line: 169; upvalues: a1 (val)
                a1_2.onDevProductApprovedByToolCallId[a1] = nil
                a1_2.onDevProductRejectedByToolCallId[a1] = nil
            end)
        end,
    }
end