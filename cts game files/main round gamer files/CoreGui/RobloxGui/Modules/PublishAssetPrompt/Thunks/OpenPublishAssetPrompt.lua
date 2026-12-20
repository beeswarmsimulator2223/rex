-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PublishAssetPrompt.Thunks.OpenPublishAssetPrompt
-- Decompile time: 1.42 ms

local Parent = script.Parent.Parent
local OpenPublishAssetPrompt = require(Parent.Actions.OpenPublishAssetPrompt)
local PromptType = require(Parent.PromptType)

return function(a1, a2, a3, a4)
    -- Line: 14
    -- upvalues: OpenPublishAssetPrompt (val), PromptType (val)
    -- types: a3: string
    return function(a1_2)
        -- Line: 15
        -- upvalues: a1 (ref), OpenPublishAssetPrompt (upval), PromptType (upval), a2 (val), a3 (val), a4 (val)
        if a1:IsA("Accessory") then
            local Model = Instance.new("Model")
            Model.Parent = a1.Parent
            a1.Parent = Model
            local BasePart = a1:FindFirstChildWhichIsA("BasePart", true)

            if BasePart ~= nil then
                Model.PrimaryPart = BasePart
                a1 = Model
            else
                print("Error: accessory to be published does not contain a BasePart")
            end
        end

        local v1 = a1
        a1_2:dispatch((OpenPublishAssetPrompt(PromptType.PublishAssetSingleStep, v1, a2, a3, a4)))
    end
end