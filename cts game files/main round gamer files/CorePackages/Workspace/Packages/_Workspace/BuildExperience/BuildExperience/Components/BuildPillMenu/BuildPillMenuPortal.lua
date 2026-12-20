-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildPillMenu.BuildPillMenuPortal
-- Decompile time: 17.83 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Display = require(Parent.Display)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local SignalsReact = require(Parent.SignalsReact)
local BuildPillMenu = require(script.Parent.BuildPillMenu)
local BuildPillMenuPageHost = require(script.Parent.BuildPillMenuPageHost)
local GetBuildPillMenuPortalStore = require(BuildExperience.Stores.GetBuildPillMenuPortalStore)
local FFlagBuildPublishNavigationSheet = require(BuildExperience.Flags.FFlagBuildPublishNavigationSheet)
local FFlagBuildExperienceAdsAndRobuxTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceAdsAndRobuxTelemetry)
local FFlagBuildPublishSheetReturnOnBack = require(BuildExperience.Flags.FFlagBuildPublishSheetReturnOnBack)
local PublishSheetController = if not FFlagBuildPublishNavigationSheet then
    nil
else
    require(BuildExperience.Components.PublishSheet.PublishSheetController)
local View = Foundation.View
local useOverlay = Foundation.Hooks.useOverlay
local useStyleSheet = Foundation.Hooks.useStyleSheet
local useTokens = Foundation.Hooks.useTokens

local function isSideSheet(a1, a2) -- Line: 48; types: a2: userdata
    local v1 = true

    if a1 == Enum.DisplaySize.Small then
        v1 = a2.Y < a2.X
    end

    return v1
end

local function getOverlayPosition(a1, a2) -- Line: 52; types: a1: userdata, a2: userdata
    local v1 = a1.AbsolutePosition
        - (if not a2:IsA("GuiObject") then Vector2.zero else a2.AbsolutePosition)
    return UDim2.fromOffset(v1.X, v1.Y)
end

return React.memo(function(a1)
    -- Line: 59
    -- upvalues: GetBuildPillMenuPortalStore (val), SignalsReact (val), useOverlay (val), useStyleSheet (val)
    -- upvalues: useTokens (val), Display (val), React (val), FFlagBuildPublishNavigationSheet (val)
    -- upvalues: FFlagBuildExperienceAdsAndRobuxTelemetry (val), View (val), BuildPillMenu (val), ReactRoblox (val)
    -- upvalues: BuildPillMenuPageHost (val), PublishSheetController (val), FFlagBuildPublishSheetReturnOnBack (val)
    -- types: a1: table
    local u6 = SignalsReact.useSignalState((GetBuildPillMenuPortalStore()).getPortalTarget)
    local u8 = useOverlay()
    local v1 = useStyleSheet()
    local v2 = useTokens()
    local v3 = Display.GetDisplayStore(false)
    local v4 = SignalsReact.useSignalState(v3.getDisplaySize)
    local v5 = SignalsReact.useSignalState(v3.getViewportSize)
    local u28 = React.useRef(nil)
    local v6, u33 = React.useState(nil)
    local v7, u38 = React.useState(false)
    local sheet = nil

    if a1.sheet ~= nil then
        local v8 = true

        if v4 == Enum.DisplaySize.Small then
            v8 = v5.Y < v5.X
        end

        if v8 then
            sheet = a1.sheet
        end
    end

    local v9 = {u6, u8}
    local u62 = React.useCallback(
        function() -- Line: 76; upvalues: u28 (val), u6 (val), u8 (val)
            local current = u28.current

            if u6 ~= nil and u8 ~= nil and current ~= nil then
                local v1 = u6.AbsolutePosition
                    - (if not u8:IsA("GuiObject") then Vector2.zero else u8.AbsolutePosition)
                current.Position = UDim2.fromOffset(v1.X, v1.Y)
            end
        end,
        v9
    )
    local v10 = {u62}
    local v11 = React.useCallback(
        function(a1) -- Line: 85; upvalues: u28 (val), u62 (val); types: a1: userdata?
            u28.current = a1
            u62()
        end,
        v10
    )
    v9 = React.useCallback(
        function(a1) -- Line: 90; upvalues: FFlagBuildPublishNavigationSheet (upval), u38 (val), u33 (val)
            if FFlagBuildPublishNavigationSheet and a1 == "publish" then
                u38(true)
                return
            end

            u33({type = "overflow", page = a1})
        end,
        {}
    )
    v10 = React.useCallback(
        function() -- Line: 101; upvalues: u33 (val)
            u33({type = "agents"})
        end,
        {}
    )
    local v12 = React.useCallback(
        function() -- Line: 107; upvalues: u33 (val)
            u33({type = "invitePicker"})
        end,
        {}
    )
    local v13 = React.useCallback(
        function() -- Line: 113; upvalues: u33 (val)
            u33({type = "playtestManagement"})
        end,
        {}
    )
    local v14 = React.useCallback(
        function() -- Line: 119; upvalues: u33 (val), FFlagBuildExperienceAdsAndRobuxTelemetry (upval)
            u33({
                type = "creator-credit",
                entryContext = if not FFlagBuildExperienceAdsAndRobuxTelemetry then nil else "pill_menu",
            })
        end,
        {}
    )
    local u102 = React.useCallback(
        function() -- Line: 126; upvalues: u33 (val)
            u33(nil)
        end,
        {}
    )
    local useCallback_9 = React.useCallback
    local v15 = {u102, a1.onOpenChat}
    local v16 = useCallback_9(
        function(a1_2) -- Line: 130; upvalues: u102 (val), a1 (val); types: a1_2: string
            u102()

            if a1.onOpenChat ~= nil then
                a1.onOpenChat(a1_2)
            end
        end,
        v15
    )
    local v17 = React.useCallback(
        function() -- Line: 137; upvalues: u38 (val)
            u38(false)
        end,
        {}
    )
    v15 = React.useCallback(
        function(a1, a2) -- Line: 144; upvalues: u33 (val); types: a1: string, a2: table
            u33({
                type = "screen",
                screen = a1,
                target = {
                    universeId = a2.universeId,
                    placeId = a2.placeId,
                    sessionId = a2.sessionId,
                    isNewGameTarget = a2.isNewGameTarget or false,
                },
            })
        end,
        {}
    )
    local v18 = {sheet}

    React.useLayoutEffect(
        function() -- Line: 157; upvalues: sheet (ref)
            if sheet == nil then
                return
            end

            local ClipsDescendants = sheet.ClipsDescendants
            sheet.ClipsDescendants = false

            return function() -- Line: 166; upvalues: sheet (upval), ClipsDescendants (val)
                sheet.ClipsDescendants = ClipsDescendants
            end
        end,
        v18
    )

    v18 = {sheet, u6, u8, u62}
    React.useLayoutEffect(
        function() -- Line: 172; upvalues: sheet (ref), u6 (val), u8 (val), u62 (val)
            if sheet ~= nil then
                return
            end

            if u6 ~= nil and u8 ~= nil then
                u62()

                local u13 = (u6:GetPropertyChangedSignal("AbsolutePosition")):Connect(u62)
                local u28 = if not u8:IsA("GuiObject") then
                    nil
                else
                    (u8:GetPropertyChangedSignal("AbsolutePosition")):Connect(u62)

                return function() -- Line: 188; upvalues: u13 (val), u28 (val)
                    u13:Disconnect()

                    if u28 ~= nil then
                        u28:Disconnect()
                    end
                end
            end
        end,
        v18
    )

    if u6 ~= nil and u8 ~= nil then
        local v19
        local createElement = React.createElement
        local Fragment = React.Fragment
        local v20 = {
            StyleLink = React.createElement(
                "StyleLink",
                {StyleSheet = v1}
            ),
        }
        local createElement_3 = React.createElement
        local v21 = {ZIndex = 999, tag = "auto-xy", testId = "build-pill-menu-overlay-container"}
        local AnchorPoint = if sheet == nil then u6.AnchorPoint else Vector2.new(1, 0)
        v21.AnchorPoint = AnchorPoint
        v21.Position = if sheet == nil then nil else UDim2.fromOffset(-v2.Padding.Large, 0)
        v21.ref = if sheet == nil then v11 else nil
        v20.Container = createElement_3(
            View,
            v21,
            {
                Pill = React.createElement(
                    BuildPillMenu,
                    {
                        target = a1.target,
                        testId = a1.testId,
                        onOpenPage = v9,
                        onOpenInvitePicker = v12,
                        onOpenPlaytestManagement = v13,
                        onOpenAgentsPage = v10,
                        onOpenCreatorCreditPage = v14,
                    }
                ),
            }
        )
        local v22 = createElement(Fragment, nil, v20)
        local createElement_5 = React.createElement
        local Fragment_2 = React.Fragment
        local v23 = {Pill = ReactRoblox.createPortal(v22, if sheet == nil then u8 else sheet)}
        local createElement_6 = React.createElement
        local v24 = {
            activePage = v6,
            target = a1.target,
            onClose = u102,
            onOpenChat = v16,
            onInvitesSent = v13,
            onOpenInvitePicker = v12,
        }
        v23.Page = createElement_6(BuildPillMenuPageHost, v24)

        if not FFlagBuildPublishNavigationSheet then
            v19 = nil
        else
            local createElement_7 = React.createElement
            v24 = {
                showPreviewButton = false,
                isOpen = v7,
                target = a1.target,
                onClose = v17,
                navigateToSubPage = v15,
            }
            v24.isCovered = if not FFlagBuildPublishSheetReturnOnBack then nil else v6 ~= nil
            v19 = createElement_7(PublishSheetController, v24)
        end

        v23.PublishSheet = v19

        return (createElement_5(Fragment_2, nil, v23))
    end

    return nil
end)