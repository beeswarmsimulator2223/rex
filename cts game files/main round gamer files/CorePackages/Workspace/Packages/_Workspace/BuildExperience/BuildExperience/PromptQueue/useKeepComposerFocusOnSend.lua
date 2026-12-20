-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.PromptQueue.useKeepComposerFocusOnSend
-- Decompile time: 3.93 ms

local UserInputService = game:GetService("UserInputService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)

require(BuildExperience.Chat.useChatSessionCore)

return function(a1) -- Line: 36; upvalues: Responsive (val), React (val), UserInputService (val); types: a1: table
    local v1 = Responsive.usePreferredInput() == Responsive.Input.Pointer
    local v2 = a1.enabled and v1
    local u16 = React.useRef(a1.isOpen)
    u16.current = a1.isOpen
    local textBoxRef = a1.textBoxRef
    local onSend = a1.onSend
    local onQueue = a1.onQueue
    local v3 = {textBoxRef}
    local u26 = React.useCallback(
        function() -- Line: 45; upvalues: u16 (val), textBoxRef (val), UserInputService (upval)
            task.delay(
                0,
                function() -- Line: 46; upvalues: u16 (upval), textBoxRef (upval), UserInputService (upval)
                    if u16.current ~= true then
                        return
                    end

                    local current = textBoxRef.current

                    if current ~= nil and current.getIsFocused() ~= true then
                        if UserInputService:GetFocusedTextBox() ~= nil then
                            return
                        end

                        current.focus()
                    end
                end
            )
        end,
        v3
    )
    local v4 = {onSend, textBoxRef, u26}
    local v5 = React.useCallback(
        function() -- Line: 61; upvalues: textBoxRef (val), onSend (val), u26 (val)
            local current = textBoxRef.current
            local v1 = false

            if current ~= nil then
                v1 = current.getIsFocused() == true
            end

            local v2 = onSend()

            if v2 and v1 then
                u26()
            end

            return v2
        end,
        v4
    )
    local v6 = {onQueue, u26}
    v3 = React.useCallback(
        function() -- Line: 71; upvalues: onQueue (val), u26 (val)
            local v1 = false

            if onQueue ~= nil then
                v1 = onQueue()
            end

            if v1 then
                u26()
            end

            return v1
        end,
        v6
    )

    if not v2 then
        return onSend, onQueue
    end

    v4 = v5

    if onQueue ~= nil then
        return v4, v3
    end

    return v4, nil
end