-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Utils.formatInlineIcon
-- Decompile time: 2.23 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local escapeRichText = require(ChatUIPrimitives.Utils.escapeRichText)

return function(a1, a2) -- Line: 24; upvalues: escapeRichText (val); types: a1: string, a2: table?
    local v1, v2
    local v3 = {"family"}
    local v4 = {family = "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"}

    if a2 ~= nil then
        local v5 = nil
        local v6 = nil

        for i, j in a2, v5, v6 do
            if i ~= "family" then
                if v4[i] == nil then
                    table.insert(v3, i)
                end

                v4[i] = j
            end
        end
    end

    table.sort(v3)

    local v7 = table.create(#v3)

    for k, n in v3 do
        v1 = escapeRichText(n)
        v2 = escapeRichText(v4[n])
        v7[k] = (("%*='%*'"):format(v1, v2))
    end

    return (("<font %*>%*</font>"):format(table.concat(v7, " "), (escapeRichText(a1))))
end