-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Reducer.PromptRequestReducer
-- Decompile time: 7.02 ms

local Parent = script.Parent.Parent
local CorePackages = game:GetService("CorePackages")
local Rodux = require(CorePackages.Packages.Rodux)
local Cryo = require(CorePackages.Packages.Cryo)
local OpenPublishAssetPrompt = require(Parent.Actions.OpenPublishAssetPrompt)
local OpenPublishAvatarPrompt = require(Parent.Actions.OpenPublishAvatarPrompt)
local OpenPublishAvatarAssetPrompt = require(Parent.Actions.OpenPublishAvatarAssetPrompt)
local OpenPublishMakeupLookPrompt = require(Parent.Actions.OpenPublishMakeupLookPrompt)
local CloseOpenPrompt = require(Parent.Actions.CloseOpenPrompt)
local OpenResultModal = require(Parent.Actions.OpenResultModal)
local CloseResultModal = require(Parent.Actions.CloseResultModal)
local OpenValidationErrorModal = require(Parent.Actions.OpenValidationErrorModal)
local SetHumanoidModel = require(Parent.Actions.SetHumanoidModel)
local SetAccessoryInstance = require(Parent.Actions.SetAccessoryInstance)
local SetPriceInRobux = require(Parent.Actions.SetPriceInRobux)
local SetPromptVisibility = require(Parent.Actions.SetPromptVisibility)
local createReducer = Rodux.createReducer
local v1 = {}

v1[OpenPublishAssetPrompt.name] = function(a1, a2) -- Line: 37; upvalues: Cryo (val)
    if a1.promptInfo.promptType == nil then
        return Cryo.Dictionary.join(
            a1,
            {promptInfo = a2.promptInfo}
        )
    end

    return Cryo.Dictionary.join(
        a1,
        {
            queue = Cryo.List.join(
                a1.queue,
                {a2.promptInfo}
            ),
        }
    )
end

v1[OpenPublishAvatarPrompt.name] = function(a1, a2) -- Line: 49; upvalues: Cryo (val)
    if a1.promptInfo.promptType == nil then
        return Cryo.Dictionary.join(
            a1,
            {promptInfo = a2.promptInfo}
        )
    end

    return Cryo.Dictionary.join(
        a1,
        {
            queue = Cryo.List.join(
                a1.queue,
                {a2.promptInfo}
            ),
        }
    )
end

v1[OpenPublishAvatarAssetPrompt.name] = function(a1, a2) -- Line: 61; upvalues: Cryo (val)
    if a1.promptInfo.promptType == nil then
        return Cryo.Dictionary.join(
            a1,
            {promptInfo = a2.promptInfo}
        )
    end

    return Cryo.Dictionary.join(
        a1,
        {
            queue = Cryo.List.join(
                a1.queue,
                {a2.promptInfo}
            ),
        }
    )
end

v1[OpenPublishMakeupLookPrompt.name] = function(a1, a2) -- Line: 73; upvalues: Cryo (val)
    if a1.promptInfo.promptType == nil then
        return Cryo.Dictionary.join(
            a1,
            {promptInfo = a2.promptInfo}
        )
    end

    return Cryo.Dictionary.join(
        a1,
        {
            queue = Cryo.List.join(
                a1.queue,
                {a2.promptInfo}
            ),
        }
    )
end

v1[SetHumanoidModel.name] = function(a1, a2) -- Line: 83; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {
            promptInfo = Cryo.Dictionary.join(
                a1.promptInfo,
                {humanoidModel = a2.humanoidModel}
            ),
        }
    )
end

v1[SetAccessoryInstance.name] = function(a1, a2) -- Line: 91; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {
            promptInfo = Cryo.Dictionary.join(
                a1.promptInfo,
                {accessoryInstance = a2.accessoryInstance}
            ),
        }
    )
end

v1[SetPriceInRobux.name] = function(a1, a2) -- Line: 99; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {
            promptInfo = Cryo.Dictionary.join(
                a1.promptInfo,
                {priceInRobux = a2.priceInRobux}
            ),
        }
    )
end

v1[CloseOpenPrompt.name] = function(a1, a2) -- Line: 107; upvalues: Cryo (val)
    if Cryo.isEmpty(a1.queue) then
        return {promptInfo = {}, queue = a1.queue}
    end

    return Cryo.Dictionary.join(
        a1,
        {
            promptInfo = a1.queue[1],
            queue = Cryo.List.removeIndex(a1.queue, 1),
        }
    )
end

v1[OpenResultModal.name] = function(a1, a2) -- Line: 120; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {resultModalType = a2.resultType}
    )
end

v1[CloseResultModal.name] = function(a1, a2) -- Line: 127; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {resultModalType = Cryo.None}
    )
end

v1[OpenValidationErrorModal.name] = function(a1, a2) -- Line: 133; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {
            promptInfo = Cryo.Dictionary.join(
                a1.promptInfo,
                {errorMessage = a2.errorMessage}
            ),
        }
    )
end

v1[SetPromptVisibility.name] = function(a1, a2) -- Line: 142; upvalues: Cryo (val)
    return Cryo.Dictionary.join(
        a1,
        {
            promptInfo = Cryo.Dictionary.join(
                a1.promptInfo,
                {promptVisible = a2.promptVisible}
            ),
        }
    )
end

return (createReducer(
    {promptInfo = {}, queue = {}},
    v1
))