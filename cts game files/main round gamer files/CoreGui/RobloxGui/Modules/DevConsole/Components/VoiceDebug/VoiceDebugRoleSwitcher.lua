-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugRoleSwitcher
-- Decompile time: 3.20 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(script.Parent.Parent.Parent.Constants)
local GetFFlagDevConsoleVoiceDebugRoleSwitcher = require(script.Parent.Parent.GetFFlagDevConsoleVoiceDebugRoleSwitcher)
local VoiceDebugViewerRole = require(script.Parent.VoiceDebugViewerRole)
local VoiceDebugRoleConstants = require(script.Parent.VoiceDebugRoleConstants)
local u32 = {}
u32[VoiceDebugViewerRole.Player] = VoiceDebugRoleConstants.Text.RoleSwitcherPlayer
u32[VoiceDebugViewerRole.Creator] = VoiceDebugRoleConstants.Text.RoleSwitcherCreator
u32[VoiceDebugViewerRole.Builder] = VoiceDebugRoleConstants.Text.RoleSwitcherBuilder

local function Segment(a1, a2, a3, a4)
    -- Line: 25
    -- upvalues: Roact (val), u32 (val), VoiceDebugRoleConstants (val), Constants (val)
    -- types: a2: boolean, a3: number, a4: function
    local createElement = Roact.createElement
    local v1 = {
        Text = u32[a1] or a1,
        AutomaticSize = Enum.AutomaticSize.X,
        Size = UDim2.new(0, 0, 0, VoiceDebugRoleConstants.ROLE_SWITCHER_SEGMENT_HEIGHT),
        LayoutOrder = a3,
        Font = Constants.Font.MainWindow,
        TextSize = Constants.DefaultFontSize.MainWindow
            + VoiceDebugRoleConstants.ROLE_SWITCHER_TEXT_SIZE_DELTA,
    }
    local Text = if not a2 then Constants.Color.BorderGray else Constants.Color.Text
    v1.TextColor3 = Text
    v1.BackgroundTransparency = 1
    v1.AutoButtonColor = false
    v1[Roact.Event.Activated] = a4

    return createElement(
        "TextButton",
        v1,
        {
            Padding = Roact.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, VoiceDebugRoleConstants.ROLE_SWITCHER_SEGMENT_PADDING_X),
                    PaddingRight = UDim.new(0, VoiceDebugRoleConstants.ROLE_SWITCHER_SEGMENT_PADDING_X),
                }
            ),
            Underline = if not a2 then
                nil
            else
                Roact.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        AnchorPoint = Vector2.new(VoiceDebugRoleConstants.ROLE_SWITCHER_UNDERLINE_ANCHOR_X, 1),
                        Position = UDim2.new(VoiceDebugRoleConstants.ROLE_SWITCHER_UNDERLINE_ANCHOR_X, 0, 1, 0),
                        Size = UDim2.new(1, -VoiceDebugRoleConstants.ROLE_SWITCHER_UNDERLINE_INSET, 0, VoiceDebugRoleConstants.ROLE_SWITCHER_UNDERLINE_HEIGHT),
                        BackgroundColor3 = Constants.Color.SelectedBlue,
                    }
                ),
        }
    )
end

return function(a1)
    -- Line: 59
    -- upvalues: GetFFlagDevConsoleVoiceDebugRoleSwitcher (val), VoiceDebugViewerRole (val)
    -- upvalues: VoiceDebugRoleConstants (val), Roact (val), Segment (val)
    -- types: a1: table
    if not GetFFlagDevConsoleVoiceDebugRoleSwitcher() then
        return nil
    end

    local v1 = VoiceDebugViewerRole.permittedRoles(a1.tabRole)

    if #v1 < VoiceDebugRoleConstants.MIN_SWITCHABLE_ROLES then
        return nil
    end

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

    for i, j in v1, v3, v4 do
        if a1.selectedRole == j then
            u49 = true
        else
            local u49 = false
        end

        v2[j] = (Segment(
            j,
            u49,
            i,
            function() -- Line: 77; upvalues: u49 (val), a1 (val), j (val)
                if not u49 then
                    a1.onRoleSelected(j)
                end
            end
        ))
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.new(0, 0, 0, VoiceDebugRoleConstants.ROLE_SWITCHER_SEGMENT_HEIGHT),
            LayoutOrder = a1.layoutOrder,
        },
        v2
    )
end