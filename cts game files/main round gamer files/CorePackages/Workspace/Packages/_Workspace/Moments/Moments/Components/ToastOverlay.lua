-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.ToastOverlay
-- Decompile time: 28.61 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local SharedFlags = require(Parent.SharedFlags)
local SignalsReact = require(Parent.SignalsReact)
local FoundationProvider = Foundation.FoundationProvider
local Snackbar_DEPRECATED = Foundation.Snackbar_DEPRECATED
local Toast = Foundation.Toast
local View = Foundation.View
local ColorMode = Foundation.Enums.ColorMode
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useScreenSize = MomentsCommon.Hooks.useScreenSize
local useStatusBarHeight = MomentsCommon.Hooks.useStatusBarHeight
local useTokens = Foundation.Hooks.useTokens
local SwipeableToastContainer = require(Moments.Components.SwipeableToast.SwipeableToastContainer)
local ThumbnailToast = require(Moments.Components.ThumbnailToast)
local GetToastStore = require(Moments.Stores.GetToastStore)

require(Moments.Stores.GetToastStore.createToastStore)

local Constants = require(Moments.Constants)
local momentLayout = require(Moments.Components.Feed.Items.Moment.momentLayout)
local useScreenBottomInset = require(Moments.Hooks.useScreenBottomInset)
local FFlagMomentsEngagementToasts = require(Moments.Flags.FFlagMomentsEngagementToasts)
local FFlagMomentsEngagementToastSwipe = require(Moments.Flags.FFlagMomentsEngagementToastSwipe)
local FFlagMomentsToastOverlayAboveSheets = require(Moments.Flags.FFlagMomentsToastOverlayAboveSheets)
local FFlagMomentsComments = SharedFlags.FFlagMomentsComments
local FFlagMomentsPostFeedbackPostingSnackbar = SharedFlags.FFlagMomentsPostFeedbackPostingSnackbar
local getExperienceDetailsSheetStore = if not FFlagMomentsToastOverlayAboveSheets then
    nil
else
    require(Moments.ExperienceDetailsSheet.Sheet.getExperienceDetailsSheetStore)
local getCommentsSheetStore = if not FFlagMomentsToastOverlayAboveSheets then
    nil
else
    if not FFlagMomentsComments then
        nil
    else
        require(Moments.Components.Comments.Sheet.getCommentsSheetStore)

local function ToastItem(a1)
    -- Line: 65
    -- upvalues: React (val), Snackbar_DEPRECATED (val), ThumbnailToast (val), Toast (val)
    -- types: a1: table
    local entry = a1.entry
    local onDismiss = a1.onDismiss
    local useEffect = React.useEffect
    local v1 = {entry.id, entry.data.duration, onDismiss}

    useEffect(
        function() -- Line: 71; upvalues: entry (val), onDismiss (val)
            local u6 = task.delay(
                entry.data.duration or 3,
                function() -- Line: 72; upvalues: onDismiss (upval), entry (upval)
                    onDismiss(entry.id)
                end
            )
            return function() -- Line: 75; upvalues: u6 (val)
                task.cancel(u6)
            end
        end,
        v1
    )

    if entry.data.variant == "snackbar" then
        return React.createElement(
            Snackbar_DEPRECATED,
            {title = entry.data.title, LayoutOrder = entry.id}
        )
    end

    local thumbnail = entry.data.thumbnail

    if thumbnail ~= nil and thumbnail ~= "" then
        return React.createElement(
            ThumbnailToast,
            {
                title = entry.data.title,
                text = entry.data.text,
                thumbnail = thumbnail,
                actions = entry.data.actions,
                LayoutOrder = entry.id,
                width = a1.toastWidth,
            }
        )
    end

    local v2 = nil

    if entry.data.actions ~= nil then
        v1 = {}

        for i, j in entry.data.actions do
            table.insert(
                v1,
                {text = j.text, onActivated = j.onActivated}
            )
        end

        v2 = v1
    end

    return React.createElement(
        Toast,
        {
            title = entry.data.title,
            text = if entry.data.text == "" then nil else entry.data.text,
            actions = v2,
            LayoutOrder = entry.id,
            width = a1.toastWidth,
        }
    )
end

local function BottomToastStack(a1)
    -- Line: 118
    -- upvalues: useDeviceInsets (val), useTokens (val), useScreenBottomInset (val), momentLayout (val), React (val)
    -- upvalues: View (val), Constants (val), FoundationProvider (val), ColorMode (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local v3 = useScreenBottomInset()

    return React.createElement(
        View,
        {
            tag = "position-bottom-center anchor-bottom-center size-full-0 auto-y",
            ZIndex = Constants.ZIndex.Toasts,
            padding = {
                bottom = UDim.new(0, v3 + momentLayout.getInfoBottomGap(v2, v3, v1.bottom) + v2.Padding.Large - v2.Padding.Medium),
                left = UDim.new(0, v1.left + v2.Padding.Large),
                right = UDim.new(0, v1.right + v2.Padding.Large),
            },
        },
        {
            DarkScope = React.createElement(
                FoundationProvider,
                {colorMode = ColorMode.Dark},
                {
                    Stack = React.createElement(
                        View,
                        {tag = "col align-x-center gap-small size-full-0 auto-y"},
                        a1.children
                    ),
                }
            ),
        }
    )
end

local function BelowHeaderToastStack(a1)
    -- Line: 154
    -- upvalues: useDeviceInsets (val), useTokens (val), useStatusBarHeight (val), React (val), View (val)
    -- upvalues: Constants (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useTokens()

    return React.createElement(
        View,
        {
            tag = "col gap-small position-top-center anchor-top-center auto-xy",
            ZIndex = Constants.ZIndex.Toasts,
            padding = {
                top = UDim.new(0, useStatusBarHeight() + v2.Size.Size_1400 + v2.Padding.Small),
                left = UDim.new(0, v1.left + v2.Padding.Large),
                right = UDim.new(0, v1.right + v2.Padding.Large),
            },
        },
        a1.children
    )
end

local function TopToastStack(a1)
    -- Line: 176
    -- upvalues: MomentsCommon (val), Foundation (val), useTokens (val), getExperienceDetailsSheetStore (val)
    -- upvalues: SignalsReact (val), FFlagMomentsComments (val), getCommentsSheetStore (val), React (val), View (val)
    -- upvalues: Constants (val), ReactRoblox (val)
    -- types: a1: table
    local v1 = MomentsCommon.Hooks.useDeviceInsets()
    local v2 = Foundation.Hooks.useOverlay()
    local v3 = useTokens()
    local v4 = false

    if getExperienceDetailsSheetStore ~= nil then
        v4 = SignalsReact.useSignalState(getExperienceDetailsSheetStore(false).getIsOpen)
    end

    local v5 = false

    if FFlagMomentsComments and getCommentsSheetStore ~= nil then
        v5 = SignalsReact.useSignalState(getCommentsSheetStore(false).getIsOpen)
    end

    local v6 = React.useRef(false)

    if v5 or v4 then
        v6.current = true
    end

    if a1.isTopShell == false or v2 == nil then
        v6.current = false
    end

    local current = false

    if a1.isTopShell ~= false then
        current = v6.current and v2 ~= nil
    end

    local v7 = if not current then
        nil
    else
        if v2 ~= nil then
            if not v2:IsA("ScreenGui") then v2:FindFirstAncestorWhichIsA("ScreenGui") else v2
        else
            nil
    local v8 = false

    if v7 ~= nil then
        v8 = v7.ScreenInsets ~= Enum.ScreenInsets.None
    end

    local v9 = React.createElement(
        View,
        {
            tag = "col gap-small position-top-center anchor-top-center auto-xy",
            testId = "moments-top-toast-stack",
            ZIndex = if not current then Constants.ZIndex.Toasts else 999,
            padding = {
                top = UDim.new(0, (if not v8 then v1.top else 0) + v3.Padding.Large),
                left = UDim.new(0, (if not v8 then v1.left else 0) + v3.Padding.Large),
                right = UDim.new(0, (if not v8 then v1.right else 0) + v3.Padding.Large),
            },
        },
        a1.children
    )

    if current and v2 ~= nil then
        return ReactRoblox.createPortal(v9, v2)
    end

    return v9
end

local function PlacedToastStacks(a1)
    -- Line: 231
    -- upvalues: useDeviceInsets (val), useTokens (val), React (val), ToastItem (val)
    -- upvalues: FFlagMomentsToastOverlayAboveSheets (val), TopToastStack (val), View (val), Constants (val)
    -- upvalues: BottomToastStack (val), BelowHeaderToastStack (val)
    -- types: a1: table
    local id, id_2, id_3, v1
    local v2 = useDeviceInsets()
    local v3 = useTokens()
    local v4 = {}
    local v5 = {}
    local v6 = {}
    local v7 = false
    local v8 = false
    local v9 = false

    for i, j in a1.toasts do
        v1 = React.createElement(
            ToastItem,
            {entry = j, onDismiss = a1.onDismiss, toastWidth = a1.toastWidth}
        )

        if j.data.placement == "bottom" then
            v8 = true
            id = j.id
            v5["Toast_" .. tostring(id)] = v1
        elseif j.data.placement ~= "belowHeader" then
            v7 = true
            id_3 = j.id
            v4["Toast_" .. tostring(id_3)] = v1
        else
            v9 = true
            id_2 = j.id
            v6["Toast_" .. tostring(id_2)] = v1
        end
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            Top = if not FFlagMomentsToastOverlayAboveSheets then
                React.createElement(
                    View,
                    {
                        tag = "col gap-small position-top-center anchor-top-center auto-xy",
                        ZIndex = Constants.ZIndex.Toasts,
                        padding = {
                            top = UDim.new(0, v2.top + v3.Padding.Large),
                            left = UDim.new(0, v2.left + v3.Padding.Large),
                            right = UDim.new(0, v2.right + v3.Padding.Large),
                        },
                    },
                    v4
                )
            else
                if not v7 then
                    nil
                else
                    React.createElement(
                        TopToastStack,
                        {children = v4, isTopShell = a1.isTopShell}
                    ),
            Bottom = if not v8 then nil else React.createElement(
                BottomToastStack,
                {children = v5}
            ),
            BelowHeader = if not v9 then nil else React.createElement(
                BelowHeaderToastStack,
                {children = v6}
            ),
        }
    )
end

local function noop() -- Line: 288
end

local function SwipeToastCard(a1)
    -- Line: 291
    -- upvalues: React (val), Snackbar_DEPRECATED (val), noop (val), ThumbnailToast (val), Toast (val)
    -- types: a1: table
    local v1
    local data = a1.entry.data

    if data.variant == "snackbar" then
        return React.createElement(
            Snackbar_DEPRECATED,
            {title = data.title}
        )
    end

    local v2 = nil

    if data.actions ~= nil then
        local v3 = {}
        v1 = nil
        local v4 = nil

        for i, j in data.actions, v1, v4 do
            table.insert(
                v3,
                {
                    text = j.text,
                    onActivated = if not a1.isExiting then j.onActivated else noop,
                }
            )
        end

        v2 = v3
    end

    local thumbnail = data.thumbnail

    if thumbnail ~= nil and thumbnail ~= "" then
        return React.createElement(
            ThumbnailToast,
            {
                title = data.title,
                text = data.text,
                thumbnail = thumbnail,
                actions = v2,
                width = a1.toastWidth,
            }
        )
    end

    local v5 = nil

    if v2 ~= nil then
        v1 = {}

        for k, n in v2 do
            table.insert(
                v1,
                {text = n.text, onActivated = n.onActivated}
            )
        end

        v5 = v1
    end

    return React.createElement(
        Toast,
        {
            title = data.title,
            text = if data.text == "" then nil else data.text,
            actions = v5,
            width = a1.toastWidth,
        }
    )
end

local function SwipeToastLayer(a1)
    -- Line: 342
    -- upvalues: useTokens (val), useStatusBarHeight (val), React (val), SwipeableToastContainer (val)
    -- upvalues: SwipeToastCard (val), Constants (val)
    -- types: a1: table
    local u24
    local v1 = useTokens()
    local v2 = useStatusBarHeight() + v1.Size.Size_1400 + v1.Padding.Small
    local v3, u15 = React.useState(Vector2.zero)
    local u19 = React.useRef({})
    _, u24 = React.useState(0)
    local v4 = {}

    for i, j in a1.entries do
        v4[j.id] = true
    end

    local v5 = {}

    for k, n in u19.current do
        v5[n.id] = true
    end

    for m, i5 in a1.entries do
        if not v5[i5.id] then
            table.insert(u19.current, i5)
        end
    end

    local u65 = React.useCallback(
        function(a1) -- Line: 369; upvalues: u19 (val), u24 (val); types: a1: number
            local v1 = {}

            for i, j in u19.current do
                if j.id ~= a1 then
                    table.insert(v1, j)
                end
            end

            u19.current = v1
            u24(function(a1) -- Line: 377; types: a1: number
                return a1 + 1
            end)
        end,
        {}
    )
    local v6 = React.useCallback(
        function(a1) -- Line: 382; upvalues: u15 (val); types: a1: userdata
            u15(a1.AbsoluteSize)
        end,
        {}
    )
    local v7 = {}

    if 0 < v3.X then
        local v8, v9

        for i6, i7 in u19.current do
            local id = i7.id
            v8 = not v4[id]
            v9 = "Toast_" .. tostring(id)
            v7[v9] = (React.createElement(
                SwipeableToastContainer,
                {
                    card = React.createElement(
                        SwipeToastCard,
                        {entry = i7, toastWidth = a1.toastWidth, isExiting = v8}
                    ),
                    width = a1.toastWidth.Offset,
                    hostSize = v3,
                    restTop = v2,
                    duration = i7.data.duration or 3,
                    isExiting = v8,
                    onDismiss = function() -- Line: 402; upvalues: a1 (val), id (val)
                        a1.onDismiss(id)
                    end,
                    onExited = function() -- Line: 405; upvalues: u65 (val), id (val)
                        u65(id)
                    end,
                }
            ))
        end
    end

    return React.createElement(
        "Frame",
        {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ZIndex = Constants.ZIndex.Toasts,
            [React.Change.AbsoluteSize] = v6,
        },
        v7
    )
end

local function SwipeToastOverlay(a1)
    -- Line: 422
    -- upvalues: React (val), PlacedToastStacks (val), FFlagMomentsToastOverlayAboveSheets (val), SwipeToastLayer (val)
    -- types: a1: table
    local v1 = {}
    local v2 = {}
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in a1.toasts, v3, v4 do
        table.insert(if j.data.placement ~= "belowHeader" then v1 else v2, j)
    end

    return React.createElement(
        React.Fragment,
        nil,
        {
            Stacks = if not (#v1 > 0) then
                nil
            else
                React.createElement(
                    PlacedToastStacks,
                    {
                        toasts = v1,
                        onDismiss = v5.onDismiss,
                        toastWidth = v5.toastWidth,
                        isTopShell = if not FFlagMomentsToastOverlayAboveSheets then nil else v5.isTopShell,
                    }
                ),
            SwipeLayer = React.createElement(
                SwipeToastLayer,
                {entries = v2, onDismiss = v5.onDismiss, toastWidth = v5.toastWidth}
            ),
        }
    )
end

return function(a1)
    -- Line: 451
    -- upvalues: GetToastStore (val), SignalsReact (val), useDeviceInsets (val), useScreenSize (val), useTokens (val)
    -- upvalues: React (val), FFlagMomentsEngagementToasts (val), FFlagMomentsEngagementToastSwipe (val)
    -- upvalues: SwipeToastOverlay (val), FFlagMomentsToastOverlayAboveSheets (val)
    -- upvalues: FFlagMomentsPostFeedbackPostingSnackbar (val), PlacedToastStacks (val), ToastItem (val)
    -- upvalues: TopToastStack (val), View (val), Constants (val)
    -- types: a1: table?
    local u3 = GetToastStore(false)
    local v1 = SignalsReact.useSignalState(u3.getToasts)
    local v2 = useDeviceInsets()
    local v3 = useScreenSize()
    local v4 = useTokens()
    local useCallback = React.useCallback
    local v5 = {u3.dismissToast}
    local v6 = useCallback(
        function(a1) -- Line: 458; upvalues: u3 (val); types: a1: number
            u3.dismissToast(a1)
        end,
        v5
    )

    if FFlagMomentsEngagementToasts and FFlagMomentsEngagementToastSwipe then
        local createElement = React.createElement
        local v7 = {toasts = v1, onDismiss = v6}
        v7.toastWidth = UDim.new(0, (math.min(400, v3.X - 40)))
        v7.isTopShell = if not FFlagMomentsToastOverlayAboveSheets then
            nil
        else
            if a1 == nil then nil else a1.isTopShell

        return createElement(SwipeToastOverlay, v7)
    end

    if #v1 == 0 then
        return nil
    end

    local v8 = UDim.new(0, (math.min(400, v3.X - 40)))

    if not FFlagMomentsPostFeedbackPostingSnackbar and not FFlagMomentsEngagementToasts then
        local v9
        v5 = {}

        for i, j in v1 do
            v9 = "Toast_" .. tostring(j.id)
            v5[v9] = (React.createElement(
                ToastItem,
                {entry = j, onDismiss = v6, toastWidth = v8}
            ))
        end

        if FFlagMomentsToastOverlayAboveSheets then
            return React.createElement(
                TopToastStack,
                {children = v5, isTopShell = if a1 == nil then nil else a1.isTopShell}
            )
        end

        return React.createElement(
            View,
            {
                tag = "col gap-small position-top-center anchor-top-center auto-xy",
                ZIndex = Constants.ZIndex.Toasts,
                padding = {
                    top = UDim.new(0, v2.top + v4.Padding.Large),
                    left = UDim.new(0, v2.left + v4.Padding.Large),
                    right = UDim.new(0, v2.right + v4.Padding.Large),
                },
            },
            v5
        )
    end

    local createElement_5 = React.createElement
    local v10 = {toasts = v1, onDismiss = v6, toastWidth = v8}
    v10.isTopShell = if not FFlagMomentsToastOverlayAboveSheets then
        nil
    else
        if a1 == nil then nil else a1.isTopShell

    return createElement_5(PlacedToastStacks, v10)
end