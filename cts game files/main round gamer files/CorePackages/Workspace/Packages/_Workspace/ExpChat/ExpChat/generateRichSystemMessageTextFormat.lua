-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.generateRichSystemMessageTextFormat
-- Decompile time: 1.45 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local UIBlox = require(Parent.UIBlox)
local summaryMessageRichText = require(ExpChat.summaryMessageRichText)
local u17 = game:DefineFastFlag("ExpChatAlignSystemMessageStyling", false)

return function(a1, a2, a3)
    -- Line: 10
    -- upvalues: u17 (val), summaryMessageRichText (val), UIBlox (val)
    -- types: a1: string, a2: boolean?, a3: function?
    if u17 and not a2 and a3 == nil then
        return summaryMessageRichText.wrapInSummaryMutedStyle(a1)
    end

    local v1 = string.format("<font color=\"#%s\">%s</font>", if not a2 then UIBlox.App.Style.Colors.LightGrey:ToHex() else UIBlox.App.Style.Colors.Red:ToHex(), a1)

    if a3 then
        v1 = a3(v1)
    end

    return v1
end