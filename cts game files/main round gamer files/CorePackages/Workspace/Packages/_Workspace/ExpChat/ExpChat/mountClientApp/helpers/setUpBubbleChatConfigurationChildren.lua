-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp.helpers.setUpBubbleChatConfigurationChildren
-- Decompile time: 10.33 ms

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Actions = ExpChat.Actions
local BubbleChatSettingsChanged = require(Actions.BubbleChatSettingsChanged)
local BubbleChatChildSettingChanged = require(Actions.BubbleChatChildSettingChanged)
local BubbleChatChildRemoved = require(Actions.BubbleChatChildRemoved)
local Config = require(ExpChat.Config)
local Flags = ExpChat.Flags
local getSetUpBubbleChatConfigurationChildProperties = require(Flags.getSetUpBubbleChatConfigurationChildProperties)
local DefaultBubbleChatChildrenCustomizationProperties = Config.DefaultBubbleChatChildrenCustomizationProperties
local u28 = {"ImageLabel", "UIGradient", "UICorner", "UIPadding"}

local function getSettingsFromInstance(a1)
    -- Line: 17
    -- upvalues: DefaultBubbleChatChildrenCustomizationProperties (val)
    local v1 = DefaultBubbleChatChildrenCustomizationProperties[a1.ClassName]
    local v2 = {}

    for k, v in pairs(v1) do
        if a1[k] ~= nil then
            v2[k] = a1[k]
        end
    end

    return v2
end

local function connectPropertyChangedSignalsToInstance(a1, a2)
    -- Line: 31
    -- upvalues: DefaultBubbleChatChildrenCustomizationProperties (val), BubbleChatChildSettingChanged (val)
    local v1 = DefaultBubbleChatChildrenCustomizationProperties[a2.ClassName]
    local v2 = {}

    for k, v in pairs(v1) do
        if a2[k] ~= nil then
            table.insert(
                v2,
                ((a2:GetPropertyChangedSignal(k)):Connect(function()
                    -- Line: 37
                    -- upvalues: a1 (val), BubbleChatChildSettingChanged (upval), a2 (val), k (val)
                    a1:dispatch((BubbleChatChildSettingChanged(a2.ClassName, k, a2[k])))
                end))
            )
        end
    end

    return v2
end

local function disconnectPropertyChangedSignalsToInstance(a1) -- Line: 47
    if a1 then
        for i, v in ipairs(a1) do
            v:Disconnect()
        end
    end
end

local function isValidBubbleChatChild(a1) -- Line: 55; upvalues: u28 (val); types: a1: userdata
    for i, v in ipairs(u28) do
        if v == a1.ClassName then
            return true
        end
    end

    return false
end

return function(a1)
    -- Line: 65
    -- upvalues: TextChatService (val), getSetUpBubbleChatConfigurationChildProperties (val)
    -- upvalues: DefaultBubbleChatChildrenCustomizationProperties (val), getSettingsFromInstance (val)
    -- upvalues: connectPropertyChangedSignalsToInstance (val), u28 (val), BubbleChatChildRemoved (val)
    -- upvalues: BubbleChatSettingsChanged (val)
    local BubbleChatConfiguration = TextChatService:FindFirstChildOfClass("BubbleChatConfiguration")

    if BubbleChatConfiguration ~= nil and getSetUpBubbleChatConfigurationChildProperties() ~= false then
        local v1, v2
        local v3 = {}
        local u9 = {}

        assert(BubbleChatConfiguration ~= nil, "BubbleChatConfiguration cannot be nil.")

        for i, v in ipairs({
            BubbleChatConfiguration:FindFirstChildOfClass("ImageLabel"),
            BubbleChatConfiguration:FindFirstChildOfClass("UIGradient"),
            BubbleChatConfiguration:FindFirstChildOfClass("UICorner"),
            (BubbleChatConfiguration:FindFirstChildOfClass("UIPadding")),
        }) do
            if v then
                v1 = getSettingsFromInstance(v)
                v3[v.ClassName] = v1
                v2 = connectPropertyChangedSignalsToInstance(a1, v)
                u9[v.ClassName] = v2
            end
        end

        BubbleChatConfiguration.ChildRemoved:Connect(function(a1_2)
            -- Line: 95
            -- upvalues: u28 (upval), u9 (val), a1 (val), BubbleChatChildRemoved (upval), BubbleChatConfiguration (val)
            -- upvalues: getSettingsFromInstance (upval), BubbleChatSettingsChanged (upval)
            -- upvalues: connectPropertyChangedSignalsToInstance (upval)
            local v1, v2, v3

            for i, v in ipairs(u28) do
                if v == a1_2.ClassName then
                    v1 = true

                    if v1 then
                        v1 = u9[a1_2.ClassName]

                        if v1 then
                            for i2, i3 in ipairs(v1) do
                                i3:Disconnect()
                            end
                        end

                        u9[a1_2.ClassName] = nil
                        a1:dispatch((BubbleChatChildRemoved(a1_2.ClassName)))

                        v1 = BubbleChatConfiguration:FindFirstChildOfClass(a1_2.ClassName)

                        if v1 then
                            v2 = getSettingsFromInstance(v1)
                            a1:dispatch((BubbleChatSettingsChanged(a1_2.ClassName, v2)))

                            v3 = connectPropertyChangedSignalsToInstance(a1, v1)
                            u9[v1.ClassName] = v3
                        end
                    end

                    return
                end
            end

            v1 = false

            if v1 then
                v1 = u9[a1_2.ClassName]

                if v1 then
                    for i4, j in ipairs(v1) do
                        j:Disconnect()
                    end
                end

                u9[a1_2.ClassName] = nil
                a1:dispatch((BubbleChatChildRemoved(a1_2.ClassName)))

                v1 = BubbleChatConfiguration:FindFirstChildOfClass(a1_2.ClassName)

                if v1 then
                    v2 = getSettingsFromInstance(v1)
                    a1:dispatch((BubbleChatSettingsChanged(a1_2.ClassName, v2)))

                    v3 = connectPropertyChangedSignalsToInstance(a1, v1)
                    u9[v1.ClassName] = v3
                end
            end
        end)

        BubbleChatConfiguration.ChildAdded:Connect(function(a1_2)
            -- Line: 112
            -- upvalues: u28 (upval), a1 (val), getSettingsFromInstance (upval), BubbleChatSettingsChanged (upval)
            -- upvalues: connectPropertyChangedSignalsToInstance (upval), u9 (val)
            local v1, v2

            for i, v in ipairs(u28) do
                if v == a1_2.ClassName then
                    v1 = true

                    if v1 and a1:getState().BubbleChatSettings[a1_2.ClassName] == nil then
                        v1 = getSettingsFromInstance(a1_2)
                        a1:dispatch((BubbleChatSettingsChanged(a1_2.ClassName, v1)))

                        v2 = connectPropertyChangedSignalsToInstance(a1, a1_2)
                        u9[a1_2.ClassName] = v2
                    end

                    return
                end
            end

            v1 = false

            if v1 and a1:getState().BubbleChatSettings[a1_2.ClassName] == nil then
                v1 = getSettingsFromInstance(a1_2)
                a1:dispatch((BubbleChatSettingsChanged(a1_2.ClassName, v1)))

                v2 = connectPropertyChangedSignalsToInstance(a1, a1_2)
                u9[a1_2.ClassName] = v2
            end
        end)

        return v3
    end

    return DefaultBubbleChatChildrenCustomizationProperties
end