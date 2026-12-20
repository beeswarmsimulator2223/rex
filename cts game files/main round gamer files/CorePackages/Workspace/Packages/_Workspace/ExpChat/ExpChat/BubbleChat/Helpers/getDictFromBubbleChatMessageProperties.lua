-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.getDictFromBubbleChatMessageProperties
-- Decompile time: 10.67 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Config = require(ExpChat.Config)

return function(a1) -- Line: 4; upvalues: Config (val); types: a1: userdata
    local v1 = {}

    for k, v in pairs(Config.DefaultBubbleChatMessagePropertiesInstanceSettings) do
        v1[k] = a1[k]
    end

    local ImageLabel = a1:FindFirstChildOfClass("ImageLabel")

    if ImageLabel then
        local v2 = {}

        for k2, i in pairs(Config.DefaultBubbleChatChildrenCustomizationProperties.ImageLabel) do
            v2[k2] = ImageLabel[k2]
        end

        v1.ImageLabel = v2
    end

    local UIGradient = a1:FindFirstChildOfClass("UIGradient")

    if UIGradient then
        local v3 = {}

        for k3, j in pairs(Config.DefaultBubbleChatChildrenCustomizationProperties.UIGradient) do
            v3[k3] = UIGradient[k3]
        end

        v1.UIGradient = v3
    end

    local UICorner = a1:FindFirstChildOfClass("UICorner")

    if UICorner then
        local v4 = {}

        for k4, k5 in pairs(Config.DefaultBubbleChatChildrenCustomizationProperties.UICorner) do
            v4[k4] = UICorner[k4]
        end

        v1.UICorner = v4
    end

    local UIPadding = a1:FindFirstChildOfClass("UIPadding")

    if UIPadding then
        local v5 = {}

        for k6, n in pairs(Config.DefaultBubbleChatChildrenCustomizationProperties.UIPadding) do
            v5[k6] = UIPadding[k6]
        end

        v1.UIPadding = v5
    end

    return v1
end