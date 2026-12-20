-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.useSummarySystemMessage
-- Decompile time: 4.39 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local Foundation = require(Parent.Foundation)
local ChatUIPrimitives = require(Parent.ChatUIPrimitives)
local Message = require(script.Parent.Message)
local MessageWriterContext = require(script.Parent.MessageWriterContext)
local useInExperienceLocalization = ChatUIPrimitives.Hooks.useInExperienceLocalization
local u30 = setmetatable(
    {},
    {__mode = "k"}
)

return function(a1, a2)
    -- Line: 28
    -- upvalues: MessageWriterContext (val), useInExperienceLocalization (val), React (val), Signals (val), u30 (val)
    -- upvalues: Message (val), Foundation (val)
    -- types: a1: userdata?
    local u4 = MessageWriterContext.useMessageWriter()
    local u6 = useInExperienceLocalization()
    local v1 = {u4, u6, a1, a2}

    React.useEffect(
        function()
            -- Line: 32
            -- upvalues: u4 (val), a1 (val), Signals (upval), a2 (val), u30 (upval), u6 (val), Message (upval)
            -- upvalues: Foundation (upval)
            if u4 and a1 ~= nil then
                local u2 = a1

                if u2.Name ~= "RBXGeneral" then
                    return
                end

                return (Signals.createEffect(function(a1)
                    -- Line: 42
                    -- upvalues: a2 (upval), u30 (upval), u2 (val), u6 (upval), u4 (upval), Message (upval)
                    -- upvalues: Foundation (upval)
                    if a2(a1) and not u30[u2] then
                        local v1 = u6("CoreScripts.TextChat.ChatWindow.SummarySystemMessage")

                        if v1 == "" then
                            v1 = "Roblox auto-generates summaries of players' messages."
                        end

                        u30[u2] = true
                        u4.write(Message.createExperienceSystemMessage(v1, "Roblox.Summary.Info:" .. u2.Name, Foundation.Enums.IconName.Nebula))
                    end
                end))
            end
        end,
        v1
    )
end