-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.Prompts
-- Decompile time: 2.36 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local PromptDismissed = require(Parent_2.Actions.PromptDismissed)
local PromptTriggered = require(Parent_2.Actions.PromptTriggered)

require(Parent_2.Types)

local createReducer = Rodux.createReducer
local v1 = {}

v1[PromptDismissed.name] = function(a1, a2) -- Line: 16; upvalues: Cryo (val); types: a1: table
    return Cryo.List.filter(
        a1,
        function(a1) -- Line: 17; upvalues: a2 (val)
            return a1.PromptId ~= a2.promptId
        end
    )
end

v1[PromptTriggered.name] = function(a1, a2) -- Line: 22; upvalues: Cryo (val); types: a1: table
    return Cryo.List.join(
        a1,
        {
            {
                PromptData = a2.promptData,
                PromptType = a2.promptType,
                PromptId = a2.promptId,
            },
        }
    )
end

return createReducer(
    {},
    v1
)