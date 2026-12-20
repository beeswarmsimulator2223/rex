-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryExperienceView
-- Decompile time: 32.70 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Motion = require(Parent.Motion)
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local SegmentedControl = Foundation.SegmentedControl
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local SearchBarContainer = require(BuildExperience.Components.SearchBar.SearchBarContainer)
local LibraryWorldBackdropView = require(script.Parent.LibraryWorldCutout.LibraryWorldBackdropView)

require(script.Parent.LibraryWorldCutout.useLibraryWorldCutoutViewModel)

local releaseFocusWithin = require(BuildExperience.utils.releaseFocusWithin)
local useTypedQueryBinding = require(script.Parent.useTypedQueryBinding)
local useHardwareInsets = require(BuildExperience.Components.ChatSheet.useHardwareInsets)
local FFlagBuildExperienceLibrary = require(Parent.SharedFlags).FFlagBuildExperienceLibrary
local FFlagBuildExperienceLibraryHeaderTopPadding = require(BuildExperience.Flags.FFlagBuildExperienceLibraryHeaderTopPadding)
local FFlagBuildExperienceLibraryPolish1204 = require(BuildExperience.Flags.FFlagBuildExperienceLibraryPolish1204)
local u69 = {}
u69.Top = {UDim2.fromOffset(-10000, -10000), (UDim2.new(1, 20000, 0, 10000))}
u69.Bottom = {UDim2.new(0, -10000, 1, 0), (UDim2.new(1, 20000, 0, 10000))}
u69.Left = {UDim2.fromOffset(-10000, 0), (UDim2.new(0, 10000, 1, 0))}
u69.Right = {UDim2.fromScale(1, 0), (UDim2.new(0, 10000, 1, 0))}

return function(a1)
    -- Line: 67
    -- upvalues: Foundation (val), useHardwareInsets (val), React (val), Motion (val), releaseFocusWithin (val)
    -- upvalues: useTypedQueryBinding (val), u69 (val), View (val), FFlagBuildExperienceLibraryHeaderTopPadding (val)
    -- upvalues: IconButton (val), FFlagBuildExperienceLibrary (val), IconName (val), InputSize (val)
    -- upvalues: ButtonVariant (val), Text (val), SearchBarContainer (val), FFlagBuildExperienceLibraryPolish1204 (val)
    -- upvalues: Button (val), SegmentedControl (val), LibraryWorldBackdropView (val)
    -- types: a1: table
    local createElement_16, v1, v2
    local u4 = Foundation.Hooks.useTokens()
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
    local bottom = useHardwareInsets().bottom
    local v3, u17 = React.useState(a1.isOpen)
    local v4, u28 = Motion.useMotion({transparency = if not a1.isOpen then 1 else 0})
    local useEffect = React.useEffect
    local v5 = {a1.isOpen, a1.showModeControl, reducedMotion, u28}

    useEffect(
        function() -- Line: 73; upvalues: a1 (val), u17 (val), u28 (val), Motion (upval), reducedMotion (val)
            local u0 = false

            if a1.isOpen then
                u17(true)
            end

            u28(
                Motion.createState(
                    {transparency = if not a1.isOpen then 1 else 0},
                    {
                        default = Motion.transition({
                            duration = if reducedMotion then 0 else if a1.showModeControl then 0.15 else 0,
                            easingStyle = Enum.EasingStyle.Quad,
                        }),
                    }
                ),
                {
                    onAnimationComplete = function(a1_2) -- Line: 86; upvalues: u0 (ref), a1 (upval), u17 (upval)
                        if a1_2 and not u0 and not a1.isOpen then
                            u17(false)
                        end
                    end,
                }
            )

            return function() -- Line: 93; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v5
    )

    local u44 = React.useRef(nil)
    local useEffect_2 = React.useEffect
    local v6 = {a1.isWorldAvailable, a1.showModeControl}

    useEffect_2(
        function() -- Line: 98; upvalues: u44 (val), a1 (val)
            local current = u44.current

            if current ~= nil and a1.isWorldAvailable == false then
                local u4 = {}
                u4[current] = current.Selectable
                local u6 = {}

                for i, j in current:GetDescendants() do
                    if j:IsA("GuiButton") then
                        u4[j] = j.Selectable
                    elseif j:IsA("TextLabel") then
                        u6[j] = j.TextTransparency
                    end
                end

                for k in u4 do
                    k.Selectable = false
                end

                for n, m in u6 do
                    n.TextTransparency = 1 - (1 - m) * 0.5
                end

                return function() -- Line: 118; upvalues: u4 (val), u6 (val)
                    for i, j in u4 do
                        i.Selectable = j
                    end

                    for k, n in u6 do
                        k.TextTransparency = n
                    end
                end
            end

            return nil
        end,
        v6
    )

    local worldCutout = a1.worldCutout
    local isTransitioning = false

    if worldCutout ~= nil then
        isTransitioning = worldCutout.isTransitioning
    end

    local progress = if worldCutout == nil then
        v4.transparency
    else
        if not isTransitioning then v4.transparency else worldCutout.progress
    local isOpen = a1.isOpen or v3 or isTransitioning
    local v7 = progress:map(function(a1) -- Line: 133; upvalues: u4 (val); types: a1: number
        return {Color3 = u4.Color.Surface.Surface_0.Color3, Transparency = a1}
    end)
    local v8, u88 = React.useState(nil)
    local isOpen_2 = a1.isOpen

    if isOpen_2 then
        isOpen_2 = false

        if a1.onQueryChanged ~= nil then
            isOpen_2 = a1.query ~= nil
        end
    end

    local onBack = a1.onBack
    local title = a1.title

    if not title then
        title = a1.assetLabel
    end

    local v9 = v8 == title
    local u115 = isOpen_2

    if u115 then
        u115 = v9

        if not u115 then
            u115 = a1.query ~= ""
        end
    end

    local useEffect_3 = React.useEffect
    local v10 = {a1.title, a1.isOpen}

    useEffect_3(
        function() -- Line: 143; upvalues: u88 (val)
            u88(nil)
        end,
        v10
    )

    local u131 = React.useRef(nil)
    local u135 = React.useRef(nil)

    local function u136(a1) -- Line: 150; upvalues: u135 (val); types: a1: userdata?
        local current = u135.current

        if a1 ~= nil and current ~= nil then
            local v1 = (Vector2.new(a1.Position.X, a1.Position.Y))
                - current.AbsolutePosition
            local v2 = false

            if 0 <= v1.X then
                v2 = false

                if 0 <= v1.Y then
                    v2 = false

                    if v1.X <= current.AbsoluteSize.X then
                        v2 = v1.Y <= current.AbsoluteSize.Y
                    end
                end
            end

            return v2
        end

        return false
    end

    local function v11() -- Line: 161; upvalues: releaseFocusWithin (upval), u131 (val)
        releaseFocusWithin(u131.current)
    end

    local u140, u141 = useTypedQueryBinding(a1.query)

    local function v12() -- Line: 165; upvalues: u141 (val), a1 (val)
        u141("")

        if a1.onSearchReset ~= nil then
            a1.onSearchReset()
            return
        end

        a1.onQueryChanged("")
    end

    local v13 = {}

    for i, j in u69 do
        createElement_16 = React.createElement
        v2 = {
            Position = j[1],
            Size = j[2],
            backgroundStyle = v7,
            testId = ("Library.Experience.SafeAreaFill.%*"):format(i),
        }
        v13[i] = (createElement_16(View, v2))
    end

    local createElement = React.createElement
    local v14 = {tag = "col", testId = "Library.Experience", Size = UDim2.new(1, 0, 1, bottom)}
    v14.backgroundStyle = {Transparency = 1}
    local v15 = {SafeAreaFill = React.createElement("Folder", nil, v13)}
    local createElement_2 = React.createElement
    local v16 = {
        LayoutOrder = 1,
        testId = "Library.Experience.Header",
        backgroundStyle = v7,
        onActivated = function() -- Line: 196
        end,
    }
    v16.selection = {Selectable = false}
    v16.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    v16.tag = {
        ["row align-y-center gap-small size-full-0 auto-y padding-x-medium"] = true,
        ["padding-top-medium"] = FFlagBuildExperienceLibraryHeaderTopPadding,
        ["padding-top-xxlarge"] = not FFlagBuildExperienceLibraryHeaderTopPadding,
        ["padding-bottom-small"] = a1.showModeControl == true,
        ["padding-bottom-medium"] = a1.showModeControl ~= true,
    }
    v16.ref = u131
    v2 = {}
    local createElement_3 = React.createElement
    local v17 = {
        LayoutOrder = 1,
        tag = "auto-xy radius-circle",
        testId = "Library.Experience.LeadingChip",
        backgroundStyle = if not a1.isOpen then u4.Color.OverMedia.OverMedia_0 else nil,
    }
    local v18 = {}
    local createElement_4 = React.createElement
    local v19 = {isCircular = true}
    local X = if onBack ~= nil then
        IconName.ChevronLargeLeft
    else
        if not FFlagBuildExperienceLibrary then IconName.X else IconName.ChevronLargeLeft
    v19.icon = X
    v19.ref = u135

    function v19.onActivated()
        -- Line: 223
        -- upvalues: onBack (val), a1 (val), releaseFocusWithin (upval), u131 (val), u88 (val), u115 (val), u141 (val)
        local onLeave = onBack or a1.onLeave
        releaseFocusWithin(u131.current)
        u88(nil)

        if u115 and onBack == nil then
            u141("")

            if a1.onSearchReset ~= nil then
                a1.onSearchReset()
                return
            end

            a1.onQueryChanged("")

            return
        end

        onLeave()
    end

    v19.size = InputSize.Large
    v19.variant = ButtonVariant.Utility
    v19.testId = if onBack == nil then "Library.Experience.Leave" else "Library.Experience.Back"
    v18.Button = createElement_4(IconButton, v19)
    v2.Leading = createElement_3(View, v17, v18)
    local v20 = if u115 then
        React.createElement(
            View,
            {LayoutOrder = 2, tag = "grow auto-y", testId = "Library.Experience.Search"},
            {
                Input = React.createElement(
                    SearchBarContainer,
                    {
                        key = title,
                        query = u140,
                        placeholder = a1.searchPlaceholder,
                        setQuery = function(a1_2) -- Line: 254; upvalues: u141 (val), a1 (val); types: a1_2: string
                            u141(a1_2)
                            a1.onQueryChanged(a1_2)
                        end,
                        clear = function()
                            -- Line: 258
                            -- upvalues: releaseFocusWithin (upval), u131 (val), u141 (val), a1 (val)
                            releaseFocusWithin(u131.current)
                            u141("")

                            if a1.onSearchReset ~= nil then
                                a1.onSearchReset()
                                return
                            end

                            a1.onQueryChanged("")
                        end,
                        onDismiss = function() -- Line: 262; upvalues: releaseFocusWithin (upval), u131 (val), u88 (val)
                            releaseFocusWithin(u131.current)
                            u88(nil)
                        end,
                        onFocusLost = function(a1) -- Line: 266; upvalues: u140 (val), u136 (val), u88 (val); types: a1: userdata?
                            if u140:getValue() == "" and not u136(a1) then
                                u88(nil)
                            end
                        end,
                        shouldFocus = v9,
                    }
                ),
            }
        )
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 2,
                tag = "fill text-heading-small text-align-x-left text-truncate-end content-emphasis",
                testId = "Library.Experience.Title",
                Text = title,
            }
        )
    v2.Title = v20
    v2.Search = if not isOpen_2 or u115 then
        nil
    else
        React.createElement(
            IconButton,
            {
                testId = "Library.Experience.Search.Action",
                LayoutOrder = if not FFlagBuildExperienceLibraryPolish1204 then 3 else 4,
                icon = IconName.MagnifyingGlass,
                onActivated = function() -- Line: 279; upvalues: u88 (val), title (val)
                    u88(title)
                end,
                size = InputSize.Large,
                variant = ButtonVariant.Utility,
            }
        )

    if not a1.isOpen or a1.onSelectAll == nil or a1.selectAllLabel == nil then
        v20 = nil
    else
        local createElement_9 = React.createElement
        v17 = {
            testId = "Library.Experience.SelectAll",
            LayoutOrder = if not FFlagBuildExperienceLibraryPolish1204 then 4 else 3,
            text = a1.selectAllLabel,
            onActivated = function() -- Line: 293; upvalues: releaseFocusWithin (upval), u131 (val), a1 (val)
                releaseFocusWithin(u131.current)
                a1.onSelectAll()
            end,
        }
        local Large = if not FFlagBuildExperienceLibraryPolish1204 then
            InputSize.Medium
        else
            InputSize.Large
        v17.size = Large
        v17.variant = ButtonVariant.Utility
        v20 = createElement_9(Button, v17)
    end

    v2.SelectAll = v20
    v15.Header = createElement_2(View, v16, v2)

    if not a1.showModeControl then
        v1 = nil
    else
        local createElement_10 = React.createElement
        v2 = {}
        local createElement_11 = React.createElement
        v17 = {
            isCircular = true,
            testId = "Library.Experience.Mode",
            segments = {
                {id = "Library", text = a1.assetLabel},
                {id = "World", text = a1.worldLabel, ref = u44},
            },
            value = if not a1.isOpen then "World" else "Library",
            onActivated = function(a1_2) -- Line: 319; upvalues: a1 (val)
                if a1_2 == "Library" then
                    a1.onShowLibrary()
                    return
                end

                if a1_2 == "World" then
                    a1.onShowWorld()
                end
            end,
        }
        local Large_2 = if not FFlagBuildExperienceLibraryPolish1204 then
            InputSize.Medium
        else
            InputSize.Large
        v17.size = Large_2
        v2.Control = createElement_11(SegmentedControl, v17)
        v1 = createElement_10(
            View,
            {
                LayoutOrder = 2,
                tag = "row align-x-center size-full-0 auto-y padding-x-medium padding-bottom-medium",
                testId = "Library.Experience.ModeRow",
                backgroundStyle = v7,
            },
            v2
        )
    end

    v15.ModeRow = v1
    local createElement_12 = React.createElement
    v16 = {
        LayoutOrder = 3,
        tag = "fill size-full-0 clip",
        testId = "Library.Experience.Content",
        ref = if worldCutout == nil then nil else worldCutout.onContentRectChanged,
    }
    v16.onAbsolutePositionChanged = if worldCutout == nil then nil else worldCutout.onContentRectChanged
    v16.onAbsoluteSizeChanged = if worldCutout == nil then nil else worldCutout.onContentRectChanged
    v2 = {}

    if worldCutout == nil then
        v20 = nil
    else
        local createElement_13 = React.createElement
        v17 = {
            ZIndex = 1,
            hole = if not worldCutout.showHole then nil else worldCutout.hole,
            progress = worldCutout.progress,
            cornerRadius = u4.Radius.Medium,
            color = u4.Color.Surface.Surface_0.Color3,
        }
        local transparency = if not isTransitioning then
            v4.transparency
        else
            worldCutout.progress:map(function() -- Line: 348
                return 0
            end)
        v17.transparency = transparency
        v17.Visible = isOpen
        v20 = createElement_13(LibraryWorldBackdropView, v17)
    end

    v2.Backdrop = v20
    v2.Body = React.createElement(
        View,
        {
            ZIndex = 2,
            testId = "Library.Experience.Body",
            Visible = isOpen,
            GroupTransparency = progress,
            backgroundStyle = if worldCutout == nil then nil else {Transparency = 1},
            tag = {["size-full clip"] = true, ["bg-surface-0"] = worldCutout == nil},
        },
        a1.children
    )
    v2.WorldViewport = if a1.isOpen or isTransitioning or a1.onWorldViewportChanged == nil then
        nil
    else
        React.createElement(
            View,
            {
                ZIndex = 3,
                tag = "size-full",
                testId = "Library.Experience.WorldViewport",
                ref = a1.onWorldViewportChanged,
                onAbsolutePositionChanged = a1.onWorldViewportChanged,
                onAbsoluteSizeChanged = a1.onWorldViewportChanged,
                backgroundStyle = {Transparency = 1},
            }
        )
    v15.Content = createElement_12(View, v16, v2)

    return createElement(View, v14, v15)
end