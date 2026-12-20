-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Sdui.seedConversationTopModalFromRequest
-- Decompile time: 1.99 ms

local AppChat = script:FindFirstAncestor("AppChat")
local u12 = (require(AppChat.Logger)):new(script.Name)
local seedConversationTopModalSduiPayload = require(script.Parent.seedConversationTopModalSduiPayload)

return function(a1, a2)
    -- Line: 7
    -- upvalues: seedConversationTopModalSduiPayload (val), u12 (val)
    -- types: a2: string
    return a1:andThen(function(a1)
        -- Line: 8
        -- upvalues: seedConversationTopModalSduiPayload (upval), a2 (val), u12 (upval)
        local responseBody = a1 and a1.responseBody
        local sdui = responseBody and responseBody.sdui
        local success, err = pcall(seedConversationTopModalSduiPayload, sdui, a2)

        if not success then
            u12:warning((("Error seeding conversationTopModal SDUI payload: %*"):format((tostring(err)))))
        end

        return a1
    end)
end