-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ClientSettings.ClientSettingsUtility
-- Decompile time: 1.09 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Colors = require(Parent.UIBlox).App.Style.Colors
local ChatWindowBackgroundColor3 = require(ExpChat.Config).ChatWindowBackgroundColor3

return {
    getBackgroundColor = function(a1, a2) -- Line: 14; upvalues: ChatWindowBackgroundColor3 (val), Colors (val); types: a1: table
        if a1.BackgroundColor3 == ChatWindowBackgroundColor3 then
            return Colors.Flint:Lerp(a1.BackgroundColor3, a2.preferredTransparency)
        end

        return a1.BackgroundColor3
    end,
    getBackgroundTransparency = function(a1, a2) -- Line: 22; types: a1: table
        return a1.BackgroundTransparency * a2.preferredTransparency
    end,
}