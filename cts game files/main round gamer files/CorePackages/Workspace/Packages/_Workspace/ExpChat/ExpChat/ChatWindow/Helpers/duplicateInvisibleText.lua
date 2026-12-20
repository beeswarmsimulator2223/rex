-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatWindow.Helpers.duplicateInvisibleText
-- Decompile time: 1.26 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Config = require(ExpChat.Config)

return function(a1, a2, a3) -- Line: 4; upvalues: Config (val)
    local v1 = a2 or Config.ChatWindowFont
    local v2 = a3 or Config.ChatWindowTextSize
    local v3 = string.gsub(a1, "transparency=[\"']%d%.?%d*[\"']", "transparency='1.0'")
    v3 = string.format("<font transparency='1.0' family='%s' weight='%s' size='%s'><stroke transparency='1.0'>%s</stroke></font>", v1.Family, string.gsub(tostring(v1.Weight), "Enum.FontWeight.", ""), v2, v3)

    if v1.Style == Enum.FontStyle.Italic then
        v3 = "<i>" .. v3 .. "</i>"
    end

    return v3
end