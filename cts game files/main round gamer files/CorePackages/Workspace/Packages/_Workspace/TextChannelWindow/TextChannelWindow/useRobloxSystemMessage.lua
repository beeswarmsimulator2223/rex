-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.useRobloxSystemMessage
-- Decompile time: 2.29 ms

local Parent = script.Parent.Parent
local React = require(Parent.React)
local Message = require(script.Parent.Message)
local MessageWriterContext = require(script.Parent.MessageWriterContext)
local useInExperienceLocalization = (require(Parent.ChatUIPrimitives)).Hooks.useInExperienceLocalization

return function()
    -- Line: 17
    -- upvalues: MessageWriterContext (val), useInExperienceLocalization (val), React (val), Message (val)
    local u2 = MessageWriterContext.useMessageWriter()
    local u4 = useInExperienceLocalization()
    local v1 = {u2, u4}
    local u11 = React.useCallback(
        function(a1, a2) -- Line: 21; upvalues: u2 (val), u4 (val), Message (upval); types: a1: string, a2: string
            if not u2 then
                return
            end

            local v1 = u4(a1)

            if v1 == "" then
                v1 = a2
            end

            if v1 == "" then
                return
            end

            u2.write(Message.createSystemMessage(v1, "Roblox.ChatDisabled.Info"))
        end,
        v1
    )
    local v2 = {u2}
    local u17 = React.useCallback(
        function() -- Line: 35; upvalues: u2 (val)
            if u2 then
                u2.remove("Roblox.ChatDisabled.Info")
            end
        end,
        v2
    )

    return (React.useMemo(
        function() -- Line: 41; upvalues: u11 (val), u17 (val)
            return {displayRobloxSystemMessage = u11, clearAvailabilityMessage = u17}
        end,
        {u11, u17}
    ))
end