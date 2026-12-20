-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.PresetChat.useAutoTrayHeight
-- Decompile time: 3.75 ms

local GuiService = game:GetService("GuiService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Config = require(ExpChat.Config)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)

local function getTopbarInsetTop() -- Line: 27; upvalues: GuiService (val)
    return GuiService.TopbarInset.Height
end

local function computeHeight(a1, a2, a3)
    -- Line: 31
    -- upvalues: Config (val)
    -- types: a1: number, a2: number, a3: number
    return (math.clamp(a1 - a2 - a3 - Config.PresetTray.ChatWindowPadding, Config.PresetTray.MinHeight, Config.PresetTray.MaxHeight))
end

return function()
    -- Line: 36
    -- upvalues: GetPresetChatStore (val), SignalsReact (val), React (val), getTopbarInsetTop (val), GuiService (val)
    -- upvalues: Config (val)
    local v1 = SignalsReact.useSignalState((GetPresetChatStore(false)).getChatWindowBottomY)
    local v2, u11 = React.useState(0)
    local v3, u16 = React.useState(getTopbarInsetTop)

    React.useEffect(
        function() -- Line: 43; upvalues: GuiService (upval), u16 (val)
            local u8 = (GuiService:GetPropertyChangedSignal("TopbarInset")):Connect(function()
                -- Line: 44
                -- upvalues: u16 (upval), GuiService (upval)
                u16(GuiService.TopbarInset.Height)
            end)
            return function() -- Line: 47; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    local v4 = React.useCallback(
        function(a1) -- Line: 52; upvalues: u11 (val); types: a1: userdata
            u11(a1.AbsoluteSize.Y)
        end,
        {}
    )

    return math.clamp(v2 - v3 - v1 - Config.PresetTray.ChatWindowPadding, Config.PresetTray.MinHeight, Config.PresetTray.MaxHeight),
        v4
end