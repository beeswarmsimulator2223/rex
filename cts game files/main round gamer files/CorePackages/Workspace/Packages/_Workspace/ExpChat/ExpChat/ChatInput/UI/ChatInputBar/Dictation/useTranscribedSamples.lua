-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.useTranscribedSamples
-- Decompile time: 1.26 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local React = require(Parent.React)

return function() -- Line: 26; upvalues: React (val)
    local u3, u4 = React.useBinding({})
    local u8 = React.useRef(nil)

    return {
        binding = u3,
        begin = function(a1) -- Line: 32; upvalues: u8 (val); types: a1: number
            u8.current = u8.current or a1
        end,
        commit = function(a1) -- Line: 38; upvalues: u8 (val), u3 (val), u4 (val); types: a1: number
            local current = u8.current
            u8.current = nil

            if current ~= nil and not (a1 < current) then
                local v1 = table.clone(u3:getValue())
                table.insert(
                    v1,
                    {startIdx = current, endIdx = a1}
                )

                u4(v1)
            end
        end,
        reset = function() -- Line: 49; upvalues: u8 (val), u4 (val)
            u8.current = nil
            u4({})
        end,
    }
end