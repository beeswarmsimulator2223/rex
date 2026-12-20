-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GamePlayButton.GamePlayButton.PlayButtonUpsellBody
-- Decompile time: 3.46 ms

local Parent = script:FindFirstAncestor("GamePlayButton").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local getTestId = RoactUtils.getTestId
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local AppLinking = require(Parent.RoactServiceTags).AppLinking
local CentralOverlay = require(Parent.CentralOverlay)
local SetCentralOverlay = CentralOverlay.Actions.SetCentralOverlay
local CloseCentralOverlay = CentralOverlay.Thunks.CloseCentralOverlay
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local extractAndStyleRichTextLinks = (require(Parent.DiscoveryUtils)).extractAndStyleRichTextLinks

return function(a1)
    -- Line: 30
    -- upvalues: useTokens (val), useDispatch (val), useRoactService (val), AppLinking (val), React (val)
    -- upvalues: extractAndStyleRichTextLinks (val), SetCentralOverlay (val), CentralOverlayType (val)
    -- upvalues: CloseCentralOverlay (val), normalizeFontFace (val), FFlagLuaAppAddTestIdsForArrow (val)
    -- upvalues: getTestId (val)
    -- types: a1: table
    local v1 = useTokens()
    local u4 = useDispatch()
    local u7 = useRoactService(AppLinking)
    local useMemo = React.useMemo
    local v2 = {a1.bodyText}
    local u13 = useMemo(
        function() -- Line: 35; upvalues: extractAndStyleRichTextLinks (upval), a1 (val)
            local v1, v2 = extractAndStyleRichTextLinks(a1.bodyText)
            return {link = if not (#v1 > 0) then nil else v1[1], styledText = v2}
        end,
        v2
    )
    local useCallback = React.useCallback
    local v3 = {a1.onCloseModal, u13.link, u4, u7}
    local v4 = useCallback(
        function()
            -- Line: 45
            -- upvalues: u13 (val), a1 (val), u4 (val), SetCentralOverlay (upval), CentralOverlayType (upval), u7 (val)
            -- upvalues: CloseCentralOverlay (upval)
            if not u13.link then
                return
            end

            a1.onCloseModal()

            u4(
                SetCentralOverlay(
                    CentralOverlayType.LeaveRobloxAlert,
                    {
                        continueFunc = function()
                            -- Line: 54
                            -- upvalues: u7 (upval), u13 (upval), u4 (upval), CloseCentralOverlay (upval)
                            u7:openURL(u13.link)
                            u4(CloseCentralOverlay())
                        end,
                    }
                )
            )
        end,
        v3
    )
    local createElement = React.createElement
    local v5 = {
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        RichText = true,
        Size = UDim2.new(1, 0, 0, 0),
        Text = u13.styledText,
        TextSize = v1.Typography.BodyLarge.FontSize,
        FontFace = normalizeFontFace(v1.Typography.BodyLarge.Font),
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextColor3 = v1.Color.Content.Emphasis.Color3,
        Active = u13.link ~= nil,
        Selectable = u13.link ~= nil,
    }
    local Activated = React.Event.Activated
    v5[Activated] = if not u13.link then nil else v4
    local Tag = React.Tag
    v5[Tag] = if not FFlagLuaAppAddTestIdsForArrow then nil else getTestId("play-button-upsell-dialog-body")

    return createElement("TextButton", v5)
end