-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.displaySystemMessage
-- Decompile time: 2.90 ms

local Parent = script:FindFirstAncestor("ExpChat").Parent
local List = require(Parent.llama).List
local u20 = (require(Parent.ExpChatShared)).Logger:new("ExpChat/" .. script.Name)
local sanitizeForRichText = require(script.Parent.sanitizeForRichText)
local FFlagEnableClientSummarySystemMessageOnLua = (require(Parent.SharedFlags)).FFlagEnableClientSummarySystemMessageOnLua

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 12
    -- upvalues: u20 (val), List (val), FFlagEnableClientSummarySystemMessageOnLua (val), sanitizeForRichText (val)
    -- types: a2: table?, a3: string, a4: userdata, a5: userdata?, a6: string?, a7: function?
    u20:debug("Display system message: {}", a3)

    local v1 = nil

    if type(a1) ~= "string" then
        v1 = table.concat(
            List.map(
                a1,
                function(a1) -- Line: 38; upvalues: a4 (val), a2 (val)
                    return a4:FormatByKey(a1, a2)
                end
            ),
            "\n"
        )
    elseif a1 ~= "" then
        local success, err = pcall(function() -- Line: 27; upvalues: a4 (val), a1 (val), a2 (val)
            return a4:FormatByKey(a1, a2)
        end)
        v1 = err

        if not success then
            v1 = a6
        end
    end

    if a5 and v1 then
        if FFlagEnableClientSummarySystemMessageOnLua then
            v1 = sanitizeForRichText(v1)

            if a7 then
                v1 = a7(v1)
            end

            a5:DisplaySystemMessage(v1, a3)

            return
        end

        a5:DisplaySystemMessage(sanitizeForRichText(v1), a3)
    end
end