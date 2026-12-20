-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.summaryMessageRichText
-- Decompile time: 5.14 ms

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Foundation = require(Parent.Foundation)
local UIBlox = require(Parent.UIBlox)
local Config = require(ExpChat.Config)
local FStringExpChatSummaryPrefixText = require(ExpChat.Flags.FStringExpChatSummaryPrefixText)
local FFlagExpChatPolishSummaryMessageUI = require(ExpChat.Flags.FFlagExpChatPolishSummaryMessageUI)

local function ceilToEven(a1) -- Line: 15; types: a1: number
    local v1 = math.ceil(a1)

    if v1 % 2 == 1 then
        v1 = v1 + 1
    end

    return (math.max(0, v1))
end

local function calculateSummaryTextSize(a1) -- Line: 23; types: a1: number
    return (math.max(0, a1 - 2))
end

local function getSummaryTextSizeFromConfiguration() -- Line: 27; upvalues: TextChatService (val), Config (val)
    local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

    if ChatWindowConfiguration then
        return (math.max(0, ChatWindowConfiguration.TextSize - 2))
    end

    return (math.max(0, Config.ChatWindowTextSize - 2))
end

return {
    getSummaryIconPrefix = function(a1)
        -- Line: 35
        -- upvalues: FFlagExpChatPolishSummaryMessageUI (val), TextChatService (val), Config (val), Foundation (val)
        -- upvalues: FStringExpChatSummaryPrefixText (val)
        -- types: a1: number?
        local v1

        if not FFlagExpChatPolishSummaryMessageUI then
            return (("<font weight='600' family='rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json'>%*</font>%*"):format(Foundation.Enums.IconName.Nebula, FStringExpChatSummaryPrefixText))
        end

        if not a1 then
            local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
            v1 = if not ChatWindowConfiguration then
                math.max(0, Config.ChatWindowTextSize - 2)
            else
                math.max(0, ChatWindowConfiguration.TextSize - 2)
        else
            v1 = math.max(0, a1 - 2)
        end

        local v2 = math.ceil(v1 * 3 / 4)

        if v2 % 2 == 1 then
            v2 = v2 + 1
        end

        return (("<font weight='600' size=\"%*\" family='rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json'>%*</font>%*"):format(math.max(0, v2), Foundation.Enums.IconName.Nebula, FStringExpChatSummaryPrefixText))
    end,
    wrapInSummaryMutedStyle = function(a1, a2, a3)
        -- Line: 46
        -- upvalues: FFlagExpChatPolishSummaryMessageUI (val), UIBlox (val), TextChatService (val), Config (val)
        -- types: a1: string, a2: string?, a3: number?
        local v1

        if not FFlagExpChatPolishSummaryMessageUI then
            return (("<font color='#%*' size=\"%*\">%*</font>"):format(a2 or "BCBEC8", Config.ChatWindowTextSize - 2, a1))
        end

        local v2 = UIBlox.App.Style.Colors.LightGrey:ToHex()

        if not a3 then
            local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
            v1 = if not ChatWindowConfiguration then
                math.max(0, Config.ChatWindowTextSize - 2)
            else
                math.max(0, ChatWindowConfiguration.TextSize - 2)
        else
            v1 = math.max(0, a3 - 2)
        end

        return (("<font color='#%*' weight='600' size=\"%*\">%*</font>"):format(v2, v1, a1))
    end,
}