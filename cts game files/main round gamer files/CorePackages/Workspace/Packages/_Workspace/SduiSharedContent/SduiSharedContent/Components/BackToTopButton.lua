-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.BackToTopButton
-- Decompile time: 12.84 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local AppPageShell = require(Parent.AppPageShell)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local Responsive = require(Parent.Responsive)
local scrollToTop = AppPageShell.scrollToTop
local backToTopClickEvent = DiscoveryAnalytics.Events.backToTopClickEvent
local useTokens = Foundation.Hooks.useTokens
local useCursor = Foundation.Hooks.useCursor
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local CursorType = Foundation.Enums.CursorType
local useLocalization = Localization.Hooks.useLocalization
local FFlagAppPageShellScrollToTopFocus = require(Parent.SharedFlags).FFlagAppPageShellScrollToTopFocus
local u58 = if not FFlagAppPageShellScrollToTopFocus then (1 / 0) else 1000000

local function scrollBackWithFocus(a1)
    -- Line: 39
    -- upvalues: TweenService (val), GuiService (val)
    -- types: a1: userdata
    local v1 = TweenService:Create(
        a1,
        TweenInfo.new(0.3),
        {CanvasPosition = Vector2.new(0, 0)}
    )
    v1:Play()

    v1.Completed:Connect(function() -- Line: 44; upvalues: GuiService (upval), a1 (val)
        GuiService:Select(a1)
    end)
end

return function(a1)
    -- Line: 49
    -- upvalues: useTokens (val), useCursor (val), CursorType (val), FFlagAppPageShellScrollToTopFocus (val)
    -- upvalues: Responsive (val), useLocalization (val), React (val), scrollToTop (val), UserGameSettings (val)
    -- upvalues: scrollBackWithFocus (val), backToTopClickEvent (val), u58 (val), normalizeFontFace (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useCursor(CursorType.RoundedRect)
    local u16 = if not FFlagAppPageShellScrollToTopFocus then
        Responsive.useLastInput() == Responsive.Input.Directional
    else
        nil

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 70),
            LayoutOrder = a1.layoutOrder,
        },
        {
            BackToTopButton = React.createElement(
                "TextButton",
                {
                    Size = UDim2.new(0.5, 0, 0, 30),
                    Position = UDim2.new(0.25, 0, 0, 20),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    SelectionOrder = u58,
                    Text = (useLocalization({backToTop = "Feature.GamePage.Action.BackToTop"})).backToTop,
                    FontFace = normalizeFontFace(v1.Typography.BodyLarge.Font),
                    TextSize = v1.Typography.BodyLarge.FontSize,
                    TextColor3 = v1.Color.Content.Emphasis.Color3,
                    TextTransparency = v1.Color.Content.Emphasis.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    SelectionImageObject = v2,
                    [React.Event.Activated] = React.useCallback(
                        function()
                            -- Line: 59
                            -- upvalues: a1 (val), FFlagAppPageShellScrollToTopFocus (upval), scrollToTop (upval)
                            -- upvalues: UserGameSettings (upval), u16 (val), scrollBackWithFocus (upval)
                            -- upvalues: backToTopClickEvent (upval)
                            local current = a1.scrollingFrameRef.current

                            if not current then
                                return
                            end

                            if FFlagAppPageShellScrollToTopFocus then
                                scrollToTop(current)
                            elseif UserGameSettings.ReducedMotion then
                                current.CanvasPosition = Vector2.new(0, 0)
                            elseif not u16 then
                                current:ScrollToTop()
                            else
                                scrollBackWithFocus(current)
                            end

                            backToTopClickEvent(a1.pageContext)
                        end,
                        {a1.scrollingFrameRef, a1.pageContext, u16}
                    ),
                }
            ),
        }
    )
end