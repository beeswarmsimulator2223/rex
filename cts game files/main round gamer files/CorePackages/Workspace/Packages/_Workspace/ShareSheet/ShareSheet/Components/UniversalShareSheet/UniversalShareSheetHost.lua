-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.UniversalShareSheet.UniversalShareSheetHost
-- Decompile time: 5.87 ms

local Parent = script:FindFirstAncestor("ShareSheet").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local ShareSheetView = require(script.Parent.Parent.ShareSheetView)
local useShareSheetViewModel = require(script.Parent.Parent.useShareSheetViewModel)
local useUniversalShareSheetViewModel = require(script.Parent.useUniversalShareSheetViewModel)
local u37 = game:DefineFastInt("ShareSheetSnackbarAutoDismissSeconds", 5)
local useOverlay = Foundation.Hooks.useOverlay
local useTokens = Foundation.Hooks.useTokens

local function UniversalShareSheetContent(a1)
    -- Line: 20
    -- upvalues: useShareSheetViewModel (val), React (val), ShareSheetView (val)
    return React.createElement(ShareSheetView, (useShareSheetViewModel(a1)))
end

return React.memo(function()
    -- Line: 25
    -- upvalues: React (val), useOverlay (val), useTokens (val), useUniversalShareSheetViewModel (val), u37 (val)
    -- upvalues: UniversalShareSheetContent (val), ReactRoblox (val), Foundation (val)
    local u3, u4 = React.useState(nil)
    local v1 = useOverlay()
    local v2 = useTokens()
    local v3 = useUniversalShareSheetViewModel()
    local u15 = React.useCallback(
        function() -- Line: 31; upvalues: u4 (val)
            u4(nil)
        end,
        {}
    )
    local v4 = {u3, u15}

    React.useEffect(
        function() -- Line: 34; upvalues: u3 (val), u37 (upval), u15 (val)
            if u3 == nil then
                return
            end

            local u4 = task.delay(u37, u15)

            return function() -- Line: 40; upvalues: u4 (val)
                task.cancel(u4)
            end
        end,
        v4
    )

    local action = if not u3 then nil else u3.action
    local v5 = if not action then
        nil
    else
        {
            onActivated = function() -- Line: 47; upvalues: u15 (val), action (val)
                u15()
                action.onActivated()

                return nil
            end,
            text = action.text,
        }
    local createElement = React.createElement
    local Fragment = React.Fragment
    local v6 = {
        ShareSheet = if not v3 then
            nil
        else
            React.createElement(
                UniversalShareSheetContent,
                {
                    context = v3.context,
                    formatSuccessSnackbarText = v3.formatSuccessSnackbarText,
                    isOpen = v3.isOpen,
                    messagePlaceholder = v3.messagePlaceholder,
                    onCloseWithReason = v3.onCloseWithReason,
                    onShareSendResultSnackbar = u4,
                    recipientSource = v3.recipientSource,
                    telemetryId = v3.telemetryId,
                    url = v3.url,
                }
            ),
    }
    v6.ShareSendResultSnackbar = if not u3 or not v1 then
        nil
    else
        ReactRoblox.createPortal(
            React.createElement(
                Foundation.Snackbar_DEPRECATED,
                {
                    testId = "share-sheet-snackbar",
                    ZIndex = 999,
                    action = v5,
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = UDim2.new(0.5, 0, 1, -v2.Padding.XLarge),
                    title = u3.title,
                }
            ),
            v1
        )

    return createElement(Fragment, nil, v6)
end)