-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Components.AudioDeviceInputDebugger
-- Decompile time: 3.46 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local React = require(CorePackages.Packages.React)

return function(a1) -- Line: 5; upvalues: React (val), Cryo (val); types: a1: table
    local u4, u5 = React.useState(true)
    local instances = a1.instances
    local mutedPlayers = a1.mutedPlayers
    local v1 = Cryo.List.map(
        Cryo.Dictionary.keys(instances),
        function(a1, a2) -- Line: 15; upvalues: mutedPlayers (val), React (upval); types: a1: userdata, a2: number
            return React.createElement(
                "TextLabel",
                {
                    RichText = true,
                    BackgroundTransparency = 1,
                    TextSize = 18,
                    Text = string.format("<b>%s</b>: %s, %s, %s", a1.Player and a1.Player.Name or "(no player)", if not a1.Active then "inactive" else "active", if not a1.Player then "unmuted" else if not mutedPlayers[a1.Player.UserId] then "unmuted" else "muted", if not a1.MutedByLocalUser then "not-mutedByLocalUser" else "mutedByLocalUser"),
                    Size = UDim2.fromOffset(20, 25),
                    AutomaticSize = Enum.AutomaticSize.X,
                    LayoutOrder = a2,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Font = Enum.Font.SourceSans,
                }
            )
        end
    )
    local createElement = React.createElement
    local v2 = {Text = "<b>AudioDeviceInputs</b>"}

    v2[React.Event.Activated] = function() -- Line: 37; upvalues: u5 (val), u4 (val)
        u5(not u4)
    end

    v2.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    v2.TextStrokeTransparency = 0.5
    v2.Size = UDim2.fromOffset(20, 25)
    v2.RichText = true
    v2.AutomaticSize = Enum.AutomaticSize.X
    v2.LayoutOrder = 0
    v2.TextXAlignment = Enum.TextXAlignment.Left
    v2.TextColor3 = Color3.fromRGB(255, 255, 255)
    v2.BackgroundTransparency = 1
    v2.Font = Enum.Font.SourceSansBold
    v2.TextSize = 20
    v1.Title = createElement("TextButton", v2)
    v1.UIListLayout = React.createElement(
        "UIListLayout",
        {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3)}
    )
    v1.UIPadding = React.createElement(
        "UIPadding",
        {
            PaddingTop = UDim.new(0, 3),
            PaddingBottom = UDim.new(0, 3),
            PaddingLeft = UDim.new(0, 3),
            PaddingRight = UDim.new(0, 3),
        }
    )

    return React.createElement(
        "ScreenGui",
        {
            AutoLocalize = false,
            DisplayOrder = 100,
            IgnoreGuiInset = true,
            OnTopOfCoreBlur = true,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        },
        React.createElement(
            "ScrollingFrame",
            {
                Active = true,
                BorderSizePixel = 0,
                ScrollBarThickness = 6,
                Size = UDim2.new(0.3333333333333333, 0, if not u4 then 0 else 0.3333333333333333, if not u4 then 25 else 0),
                Position = UDim2.new(0, 0, 1, 0),
                AnchorPoint = Vector2.new(0, 1),
                AutomaticCanvasSize = Enum.AutomaticSize.XY,
                BackgroundColor3 = Color3.fromRGB(50, 50, 50),
                CanvasSize = UDim2.new(0, 0, 0, #Cryo.Dictionary.keys(instances) * 28),
                BackgroundTransparency = if not u4 then 1 else 0.2,
            },
            v1
        )
    )
end