-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.useWelcomeSystemMessage
-- Decompile time: 4.35 ms

local Parent = script.Parent.Parent
local Players = game:GetService("Players")
local React = require(Parent.React)
local Message = require(script.Parent.Message)
local MessageWriterContext = require(script.Parent.MessageWriterContext)
local getWhisperChannelOtherDisplayName = require(script.Parent.getWhisperChannelOtherDisplayName)
local useInExperienceLocalization = require(Parent.ChatUIPrimitives).Hooks.useInExperienceLocalization
local u34 = setmetatable(
    {},
    {__mode = "k"}
)

local function isWhisperChannel(a1) -- Line: 25; types: a1: userdata
    return string.find(a1.Name, "^RBXWhisper") ~= nil
end

return function(a1, a2)
    -- Line: 29
    -- upvalues: MessageWriterContext (val), useInExperienceLocalization (val), React (val), u34 (val)
    -- upvalues: getWhisperChannelOtherDisplayName (val), Message (val), Players (val)
    -- types: a1: userdata?, a2: string
    local u4 = MessageWriterContext.useMessageWriter()
    local u6 = useInExperienceLocalization()
    local v1 = {u4, u6, a1, a2}

    React.useEffect(
        function()
            -- Line: 33
            -- upvalues: u4 (val), a1 (val), u34 (upval), getWhisperChannelOtherDisplayName (upval), a2 (val), u6 (val)
            -- upvalues: Message (upval), Players (upval)
            if u4 and a1 ~= nil then
                local u2 = a1

                if string.find(u2.Name, "^RBXWhisper") ~= nil and not u34[u2] then
                    local function trySend()
                        -- Line: 42
                        -- upvalues: u34 (upval), u2 (val), getWhisperChannelOtherDisplayName (upval), a2 (upval)
                        -- upvalues: u6 (upval), u4 (upval), Message (upval)
                        if u34[u2] then
                            return true
                        end

                        local v1 = getWhisperChannelOtherDisplayName(u2, a2)

                        if not v1 then
                            return false
                        end

                        local v2 = u6(
                            "CoreScripts.TextChat.Notification.WhisperChat.Created",
                            {RBX_NAME = v1}
                        )

                        if v2 == "" then
                            return false
                        end

                        u34[u2] = true
                        u4.write(Message.createSystemMessage(v2, "Roblox.Whisper.Welcome.Sent:" .. u2.Name))

                        return true
                    end

                    if trySend() then
                        return
                    end

                    local u16 = nil
                    local u17 = nil

                    local function retry() -- Line: 71; upvalues: trySend (val), u16 (ref), u17 (ref)
                        if trySend() then
                            u16:Disconnect()
                            u17:Disconnect()
                        end
                    end

                    u16 = (u2.ChildAdded:Connect(retry))
                    u17 = (Players.PlayerAdded:Connect(retry))

                    return function() -- Line: 67; upvalues: u16 (ref), u17 (ref)
                        u16:Disconnect()
                        u17:Disconnect()
                    end
                end
            end
        end,
        v1
    )
end