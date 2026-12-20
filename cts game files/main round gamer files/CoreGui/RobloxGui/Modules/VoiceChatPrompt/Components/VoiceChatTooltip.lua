-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChatPrompt.Components.VoiceChatTooltip
-- Decompile time: 4.17 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")

require(CorePackages.Workspace.Packages.SharedFlags)

local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local React = require(CorePackages.Packages.React)
local Roact = require(CorePackages.Packages.Roact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Utility = require(RobloxGui.Modules.Settings.Utility)
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local FIntVoiceChatTooltipDelay = require(RobloxGui.Modules.Flags.FIntVoiceChatTooltipDelay)
local Constants = require(RobloxGui.Modules.TopBar.Constants)
local TopBarHeight = Constants.TopBarHeight

return function(a1)
    -- Line: 33
    -- upvalues: useStyle (val), React (val), GuiService (val), FIntVoiceChatTooltipDelay (val), Utility (val)
    -- upvalues: TopBarHeight (val), Constants (val), Roact (val), StyledTextLabel (val), CoreGui (val)
    -- upvalues: TooltipOrientation (val), withTooltip (val)
    -- types: a1: table
    local u2 = useStyle()
    local u6 = React.useRef(nil)
    local onClose = a1.onClose
    local useEffect = React.useEffect
    local v1 = {a1.showPrompt}

    useEffect(
        function()
            -- Line: 39
            -- upvalues: a1 (val), u6 (val), GuiService (upval), onClose (val), FIntVoiceChatTooltipDelay (upval)
            if a1.showPrompt then
                u6.current = GuiService.MenuOpened:Connect(function()
                    -- Line: 41
                    -- upvalues: u6 (upval), onClose (upval)
                    if u6.current then
                        u6.current:Disconnect()

                        u6.current = nil
                        onClose()
                    end
                end)
                task.delay(
                    FIntVoiceChatTooltipDelay,
                    function() -- Line: 48; upvalues: u6 (upval), a1 (upval), onClose (upval)
                        if u6.current then
                            u6.current:Disconnect()

                            u6.current = nil
                        end

                        if a1.showPrompt then
                            onClose()
                        end
                    end
                )
            end

            return function() -- Line: 59; upvalues: u6 (upval)
                if u6.current then
                    u6.current:Disconnect()

                    u6.current = nil
                end
            end
        end,
        v1
    )

    local u20 = if not (Utility:IsSmallTouchScreen()) then 64 else 64
    local u26 = Constants.useDisplayScaleState(TopBarHeight)

    return (withTooltip(
        {
            minContentWidth = 240,
            headerText = a1.titleText,
            renderCustomComponents = function(a1_2) -- Line: 78; upvalues: Roact (upval), StyledTextLabel (upval), a1 (val), u2 (val)
                return Roact.createElement(
                    StyledTextLabel,
                    {
                        layoutOrder = 0,
                        text = a1.subtitleText,
                        textTruncate = Enum.TextTruncate.None,
                        textXAlignment = Enum.TextXAlignment.Left,
                        fontStyle = u2.Font.CaptionSmall,
                        colorStyle = u2.Theme.TextDefault,
                        automaticSize = Enum.AutomaticSize.XY,
                    }
                )
            end,
            onClose = onClose,
            backgroundColor = u2.Theme.BackgroundUIDefault.Color,
            backgroundTransparency = u2.Theme.BackgroundUIDefault.Transparency,
        },
        {
            DisplayOrder = 10,
            guiTarget = CoreGui,
            active = a1.showPrompt,
            preferredOrientation = TooltipOrientation.Bottom,
        },
        function(a1) -- Line: 101; upvalues: Roact (upval), u20 (val), u26 (ref), React (upval)
            return Roact.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, u20, 0, u26),
                    [React.Change.AbsoluteSize] = a1,
                    [React.Change.AbsolutePosition] = a1,
                }
            )
        end
    ))
end