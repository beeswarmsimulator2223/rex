-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarEditorPrompts.Reducer.PromptInfo
-- Decompile time: 2.13 ms

local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent
local PromptType = require(Parent.PromptType)
local CloseOpenPrompt = require(Parent.Actions.CloseOpenPrompt)
local OpenPrompt = require(Parent.Actions.OpenPrompt)
local CreateOutfitConfirmed = require(Parent.Actions.CreateOutfitConfirmed)
local createReducer = Rodux.createReducer
local v1 = {}

v1[CloseOpenPrompt.name] = function(a1, a2) -- Line: 32; upvalues: Cryo (val)
    if Cryo.isEmpty(a1.queue) then
        return {queue = a1.queue, infoQueue = a1.infoQueue}
    end

    return Cryo.Dictionary.join(
        a1.infoQueue[1],
        {
            promptType = a1.queue[1],
            queue = Cryo.List.removeIndex(a1.queue, 1),
            infoQueue = Cryo.List.removeIndex(a1.infoQueue, 1),
        }
    )
end

v1[OpenPrompt.name] = function(a1, a2) -- Line: 47; upvalues: Cryo (val)
    if a1.promptType == nil then
        return Cryo.Dictionary.join(
            a1,
            {promptType = a2.promptType},
            a2.promptInfo
        )
    end

    return Cryo.Dictionary.join(
        a1,
        {
            queue = Cryo.List.join(
                a1.queue,
                {a2.promptType}
            ),
            infoQueue = Cryo.List.join(
                a1.infoQueue,
                {a2.promptInfo}
            ),
        }
    )
end

v1[CreateOutfitConfirmed.name] = function(a1, a2) -- Line: 60; upvalues: Cryo (val), PromptType (val)
    return Cryo.Dictionary.join(
        a1,
        {promptType = PromptType.EnterOutfitName}
    )
end

return (createReducer(
    {queue = {}, infoQueue = {}},
    v1
))