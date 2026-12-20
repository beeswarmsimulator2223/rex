-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceSourceToggle
-- Decompile time: 3.88 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Parent.Constants)
local VoiceDebugSource = require(script.Parent.VoiceDebugSource)
local u23 = {
    {label = "In-experience", source = VoiceDebugSource.InExperience},
    {label = "Party voice", source = VoiceDebugSource.Party},
}
local u29 = UDim.new(0, 8)

local function resolveActivatedSource(a1, a2) -- Line: 28; types: a1: string, a2: string
    if a1 == a2 then
        return nil
    end

    return a2
end

local function Segment(a1, a2, a3, a4)
    -- Line: 35
    -- upvalues: Constants (val), Roact (val), u29 (val)
    -- types: a2: boolean, a3: number, a4: function
    local Text = a2 and Constants.Color.Text or Constants.Color.BorderGray
    local createElement = Roact.createElement
    local v1 = {
        Text = a1.label,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 0, 20),
        LayoutOrder = a3,
        Font = Constants.Font.MainWindow,
        TextSize = Constants.DefaultFontSize.MainWindow + -2,
        TextColor3 = Text,
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        [Roact.Event.Activated] = a4,
    }
    local v2 = {
        Padding = Roact.createElement(
            "UIPadding",
            {PaddingLeft = u29, PaddingRight = u29}
        ),
    }
    local v3 = a2
        and Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.new(0.5, 0, 1, 0),
                Size = UDim2.new(1, -8, 0, 2),
                BackgroundColor3 = Constants.Color.SelectedBlue,
            }
        )
        or nil
    v2.Underline = v3

    return createElement("TextButton", v1, v2)
end

return function(a1) -- Line: 64; upvalues: Roact (val), u23 (val), Segment (val); types: a1: table
    local source, v1
    local v2 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local v3 = nil
    local v4 = nil

    for i, j in u23, v3, v4 do
        source = j.source
        v1 = a1.source == j.source
        v2[source] = (Segment(
            j,
            v1,
            i,
            function() -- Line: 73; upvalues: a1 (val), j (val)
                local source = a1.source
                local source_2 = j.source
                local v1 = if source ~= source_2 then source_2 else nil

                if v1 then
                    a1.onSourceChanged(v1)
                end
            end
        ))
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.new(0, 0, 0, 20),
            LayoutOrder = a1.layoutOrder,
        },
        v2
    )
end