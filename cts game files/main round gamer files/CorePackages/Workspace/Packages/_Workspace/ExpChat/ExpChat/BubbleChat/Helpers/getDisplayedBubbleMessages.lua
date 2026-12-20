-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.getDisplayedBubbleMessages
-- Decompile time: 2.49 ms

local Parent = (script:FindFirstAncestor("ExpChat")).Parent
local List = require(Parent.llama).List
local isBorderlessBubbleChatMessage = require(script.Parent.isBorderlessBubbleChatMessage)
local getBubbleDurationInMillis = require(script.Parent.getBubbleDurationInMillis)
local getBubbleChatStartTimeMillis = require(script.Parent.getBubbleChatStartTimeMillis)

return function(a1, a2, a3, a4)
    -- Line: 18
    -- upvalues: isBorderlessBubbleChatMessage (val), List (val), getBubbleChatStartTimeMillis (val)
    -- upvalues: getBubbleDurationInMillis (val)
    -- types: a1: table, a2: number, a3: number, a4: number
    local v1 = 0

    for i = #a1, 1, -1 do
        if a1[i].isVisibleInBubbleChat and isBorderlessBubbleChatMessage(a1[i]) then
            v1 = i
            break
        end
    end

    local u32 = if v1 ~= #a1 then v1 + 1 else v1

    return List.filter(
        a1,
        function(a1_2, a2_2)
            -- Line: 36
            -- upvalues: u32 (val), a1 (val), a3 (val), a4 (val), getBubbleChatStartTimeMillis (upval)
            -- upvalues: getBubbleDurationInMillis (upval), a2 (val)
            local isVisibleInBubbleChat = false

            if u32 <= a2_2 then
                isVisibleInBubbleChat = false

                if #a1 - a3 < a2_2 then
                    isVisibleInBubbleChat = a1_2.isVisibleInBubbleChat
                        and a4 - getBubbleChatStartTimeMillis(a1_2)
                            < getBubbleDurationInMillis(a1_2, a2)
                end
            end

            return isVisibleInBubbleChat
        end
    )
end