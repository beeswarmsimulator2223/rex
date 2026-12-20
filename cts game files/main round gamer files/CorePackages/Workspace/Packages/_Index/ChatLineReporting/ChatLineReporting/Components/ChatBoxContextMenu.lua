-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatLineReporting.ChatLineReporting.Components.ChatBoxContextMenu
-- Decompile time: 3.37 ms

local GuiService = game:GetService("GuiService")
local ChatLineReporting = script:FindFirstAncestor("ChatLineReporting")
local Parent = ChatLineReporting.Parent
local UIBlox = require(Parent.UIBlox)
local Otter = require(Parent.Otter)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local CurrentCamera = game.Workspace.CurrentCamera
local Constants = require(ChatLineReporting.Common.Constants)
local React = require(Parent.React)
local Images = UIBlox.App.ImageSet.Images
local ContextualMenu = UIBlox.App.Menu.ContextualMenu
local MenuDirection = UIBlox.App.Menu.MenuDirection
local ChatLineReportRoot = require(ChatLineReporting.Components.ChatLineReportRoot)
local GetFFlagMemoizeChatReportingMenu = (require(Parent.SharedFlags)).GetFFlagMemoizeChatReportingMenu
local u49 = {motorCallback = Otter.instant}
u49.open = {targetValue = 1}
u49.close = {targetValue = 0}
local u53 = {reportAbuse = "Feature.ReportAbuse.Action.EnterChatLineReporting"}

return function(a1)
    -- Line: 34
    -- upvalues: useLocalization (val), u53 (val), CurrentCamera (val), Constants (val), React (val)
    -- upvalues: ContextualMenu (val), Images (val), GuiService (val), ChatLineReportRoot (val)
    -- upvalues: GetFFlagMemoizeChatReportingMenu (val), MenuDirection (val), u49 (val)
    local v1 = useLocalization(u53)
    local ViewportSize = if not CurrentCamera then
        Vector2.new(Constants.ViewportSize, Constants.ViewportSize)
    else
        CurrentCamera.ViewportSize
    local u16 = React.useRef(nil)
    local v2 = {u16, ViewportSize}

    React.useEffect(
        function() -- Line: 41; upvalues: u16 (val), ViewportSize (val), Constants (upval)
            if u16.current
                and ViewportSize.X
                    < u16.current.AbsolutePosition.X + u16.current.AbsoluteSize.X then
                u16.current.AnchorPoint = Vector2.new(1, 0)
                u16.current.Position = UDim2.new(1, Constants.FramePositionXOffsetLeft, 0, Constants.FramePositionYOffset)
            end
        end,
        v2
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(Constants.FrameSizeXScale, Constants.FrameSizeXOffset, 1, 0),
            Position = UDim2.new(1, Constants.FramePositionXOffset, 0, Constants.FramePositionYOffset),
            ref = u16,
        },
        {
            ContextualMenu = React.createElement(
                ContextualMenu,
                {
                    closeBackgroundVisible = false,
                    open = true,
                    buttonProps = {
                        {
                            icon = Images["icons/actions/feedback"],
                            text = v1.reportAbuse,
                            onActivated = function()
                                -- Line: 66
                                -- upvalues: GuiService (upval), ChatLineReportRoot (upval)
                                -- upvalues: GetFFlagMemoizeChatReportingMenu (upval), a1 (val)
                                if not GuiService.MenuIsOpen then
                                    ChatLineReportRoot.initialize(if not GetFFlagMemoizeChatReportingMenu() then a1.messages else a1.getMessages())
                                else
                                    local u2 = nil
                                    u2 = (GuiService.MenuClosed:Connect(function()
                                        -- Line: 72
                                        -- upvalues: ChatLineReportRoot (upval)
                                        -- upvalues: GetFFlagMemoizeChatReportingMenu (upval), a1 (upval), u2 (ref)
                                        ChatLineReportRoot.initialize(if not GetFFlagMemoizeChatReportingMenu() then a1.messages else a1.getMessages())
                                        u2:Disconnect()
                                    end))
                                end

                                a1.setContextMenuOpen(false)
                            end,
                        },
                    },
                    elementHeight = Constants.TopBannerSize,
                    menuDirection = MenuDirection.Down,
                    horizontalAlignment = Enum.HorizontalAlignment.Left,
                    openPositionX = UDim.new(0, 0),
                    openPositionY = UDim.new(0, 0),
                    borderCornerRadius = Constants.ContextualMenuBorderRadius,
                    motorOverrideOptions = u49,
                    background = {
                        Transparency = a1.backgroundTransparency,
                        Color = a1.backgroundColor3,
                    },
                    screenSize = ViewportSize,
                    onDismiss = function() -- Line: 51; upvalues: a1 (val)
                        a1.setContextMenuOpen(false)
                    end,
                }
            ),
        }
    )
end