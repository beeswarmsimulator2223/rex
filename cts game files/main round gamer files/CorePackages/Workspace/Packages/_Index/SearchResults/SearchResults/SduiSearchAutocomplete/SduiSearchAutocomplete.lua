-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SearchResults.SearchResults.SduiSearchAutocomplete.SduiSearchAutocomplete
-- Decompile time: 12.73 ms

local Parent = script:FindFirstAncestor("SearchResults").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local SignalsReact = require(Parent.SignalsReact)
local RoactGamepad = require(Parent.RoactGamepad)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local useUiStatus = SduiSharedUtilities.useUiStatus
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local getSearchAutocompleteConfigKey = require(script.Parent.getSearchAutocompleteConfigKey)
local getTopmostFocusableDescendant = require(script.Parent.getTopmostFocusableDescendant)
local SearchAutocompleteSurface = require(script.Parent.SearchAutocompleteSurface)
local useTokens = Foundation.Hooks.useTokens

local function getDisplayedPrefix(a1, a2, a3, a4) -- Line: 21; types: a1: string, a2: string, a3: string?, a4: boolean
    if a2 == "" then
        return ""
    end

    if a1 ~= "" and a3 ~= "Error" then
        if a3 == "Resolved" and not a4 then
            return a2
        end

        return a1
    end

    return a2
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 43
        -- upvalues: useTokens (val), React (val), getSearchAutocompleteConfigKey (val), useUiStatus (val)
        -- upvalues: getSduiApiStore (val), SignalsReact (val), getTopmostFocusableDescendant (val), RoactGamepad (val)
        -- upvalues: SduiFeatureEntryPoint (val), SearchAutocompleteSurface (val)
        -- types: a1: table
        local XSmall
        local v1 = useTokens()
        local u7, v2 = React.useState(nil)
        local u12, v3 = React.useState(nil)
        local v4, u18 = React.useState(0)
        local u22 = React.useRef(nil)
        local u25 = getSearchAutocompleteConfigKey(a1.prefix)
        local v5 = useUiStatus(u25)
        local v6 = {u25}

        SignalsReact.useSignalState(
            (React.useCallback(
                function(a1) -- Line: 53; upvalues: getSduiApiStore (upval), u25 (val)
                    local v1, v2 = getSduiApiStore().getData(u25)
                    v1.data(a1)
                    v1.status(a1)

                    return v2
                end,
                v6
            ))
        )

        _, v6 = getSduiApiStore().getData(u25)
        local v7 = React.useRef("")
        local current = v7.current
        local prefix = a1.prefix
        v7.current = if prefix ~= "" then
            if current == "" then
                prefix
            else
                if v5 == "Error" then
                    prefix
                else
                    if v5 ~= "Resolved" then current else if v6 then current else prefix
        else
            ""
        local current_2 = v7.current
        local useEffect = React.useEffect
        local v8 = {u7, a2, a1.nextSelectionUp}

        useEffect(
            function()
                -- Line: 68
                -- upvalues: u7 (val), getTopmostFocusableDescendant (upval), a1 (val), u22 (val), a2 (val), u18 (val)
                if u7 == nil then
                    return
                end

                local u1 = {}
                local u2 = nil
                local u3 = nil
                local u4 = false
                local u5 = false

                local function unlinkRow() -- Line: 82; upvalues: u2 (ref), u3 (ref)
                    if u2 then
                        u2.NextSelectionUp = u3
                        u2 = nil
                        u3 = nil
                    end
                end

                local function updateFocusable()
                    -- Line: 89
                    -- upvalues: u4 (ref), getTopmostFocusableDescendant (upval), u7 (upval), u2 (ref), u3 (ref)
                    -- upvalues: a1 (upval), u22 (upval), a2 (upval)
                    u4 = false
                    local v1 = getTopmostFocusableDescendant(u7)

                    if u2 ~= v1 then
                        if u2 then
                            u2.NextSelectionUp = u3
                            u2 = nil
                            u3 = nil
                        end

                        if v1 then
                            u2 = v1
                            u3 = v1.NextSelectionUp
                        end
                    end

                    if v1 then
                        v1.NextSelectionUp = if not a1.nextSelectionUp then
                            nil
                        else
                            a1.nextSelectionUp.current
                    end

                    u22.current = v1

                    if typeof(a2) == "function" then
                        a2(v1)
                        return
                    end

                    if typeof(a2) == "table" then
                        a2.current = v1
                    end
                end

                local function requestUpdate() -- Line: 109; upvalues: u4 (ref), u5 (ref), updateFocusable (val)
                    if u4 then
                        return
                    end

                    u4 = true
                    task.defer(function() -- Line: 114; upvalues: u5 (upval), u4 (upval), updateFocusable (upval)
                        if not u5 and u4 then
                            updateFocusable()
                        end
                    end)
                end

                local function trackRow(a1)
                    -- Line: 120
                    -- upvalues: u1 (val), requestUpdate (val)
                    -- types: a1: userdata
                    if a1:IsA("GuiObject") and not u1[a1] then
                        u1[a1] = {
                            a1.AncestryChanged:Connect(requestUpdate),
                            (a1:GetPropertyChangedSignal("Selectable")):Connect(requestUpdate),
                            (a1:GetPropertyChangedSignal("Visible")):Connect(requestUpdate),
                            ((a1:GetPropertyChangedSignal("AbsolutePosition")):Connect(requestUpdate)),
                        }
                    end
                end

                local function untrackRow(a1) -- Line: 131; upvalues: u1 (val); types: a1: userdata
                    local v1 = u1[a1]

                    if v1 then
                        for i, j in v1 do
                            j:Disconnect()
                        end

                        u1[a1] = nil
                    end
                end

                for i, j in u7:GetDescendants() do
                    trackRow(j)
                end

                updateFocusable()
                u18(u7.AbsoluteSize.Y)

                local u41 = u7.DescendantAdded:Connect(function(a1)
                    -- Line: 148
                    -- upvalues: trackRow (val), u4 (ref), u5 (ref), updateFocusable (val)
                    trackRow(a1)

                    if u4 then
                        return
                    end

                    u4 = true
                    task.defer(function() -- Line: 114; upvalues: u5 (upval), u4 (upval), updateFocusable (upval)
                        if not u5 and u4 then
                            updateFocusable()
                        end
                    end)
                end)
                local u48 = u7.DescendantRemoving:Connect(function(a1)
                    -- Line: 152
                    -- upvalues: u1 (val), u4 (ref), u5 (ref), updateFocusable (val)
                    local v1 = u1[a1]

                    if v1 then
                        for i, j in v1 do
                            j:Disconnect()
                        end

                        u1[a1] = nil
                    end

                    if u4 then
                        return
                    end

                    u4 = true
                    task.defer(function() -- Line: 114; upvalues: u5 (upval), u4 (upval), updateFocusable (upval)
                        if not u5 and u4 then
                            updateFocusable()
                        end
                    end)
                end)
                local u58 = (u7:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 140
                    -- upvalues: u18 (upval), u7 (upval)
                    u18(u7.AbsoluteSize.Y)
                end)

                return function()
                    -- Line: 157
                    -- upvalues: u5 (ref), u41 (val), u48 (val), u58 (val), u1 (val), u2 (ref), u3 (ref), u22 (upval)
                    -- upvalues: a2 (upval)
                    local v1
                    u5 = true

                    u41:Disconnect()
                    u48:Disconnect()
                    u58:Disconnect()

                    local v2 = nil
                    local v3 = nil

                    for i in u1, v2, v3 do
                        v1 = u1[i]

                        if v1 then
                            for j, k in v1 do
                                k:Disconnect()
                            end

                            u1[i] = nil
                        end
                    end

                    if u2 then
                        u2.NextSelectionUp = u3
                        u2 = nil
                        u3 = nil
                    end

                    u22.current = nil

                    if typeof(a2) == "function" then
                        a2(nil)
                        return
                    end

                    if typeof(a2) == "table" then
                        a2.current = nil
                    end
                end
            end,
            v8
        )

        local useEffect_2 = React.useEffect
        v8 = {u12, a1.onAbsoluteSizeChange}

        useEffect_2(
            function() -- Line: 175; upvalues: u12 (val), a1 (val)
                if u12 ~= nil and a1.onAbsoluteSizeChange ~= nil then
                    a1.onAbsoluteSizeChange(u12)

                    local u16 = (u12:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                        -- Line: 179
                        -- upvalues: a1 (upval), u12 (upval)
                        a1.onAbsoluteSizeChange(u12)
                    end)

                    return function() -- Line: 184; upvalues: u16 (val)
                        u16:Disconnect()
                    end
                end
            end,
            v8
        )

        if a1.prefix == "" then
            return nil
        end

        local v9 = v4 + (if not (v4 > 0) then 0 else v1.Padding.XSmall)
        v8 = math.max(0, (math.min(v9, a1.maxHeight or v9)))
        local createElement = React.createElement
        local Frame = RoactGamepad.Focusable.Frame
        local v10 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            SelectionGroup = true,
            LayoutOrder = a1.LayoutOrder,
        }
        local v11 = if not a1.Size then
            UDim2.new(1, 0, 0, v8)
        else
            UDim2.new(a1.Size.X.Scale, a1.Size.X.Offset, 0, v8)
        v10.Size = v11
        v10.SelectionBehaviorDown = Enum.SelectionBehavior.Stop
        v10.defaultChild = u22
        v10.inputBindings = if not a1.onCancel then
            nil
        else
            {
                CancelSearch = RoactGamepad.Input.onBegin(Enum.KeyCode.ButtonB, a1.onCancel),
            }
        v10.ref = v3

        return createElement(
            Frame,
            v10,
            {
                Scroll = React.createElement(
                    "ScrollingFrame",
                    {
                        ScrollBarThickness = 0,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Selectable = false,
                        ClipsDescendants = true,
                        Size = UDim2.fromScale(1, 1),
                        CanvasSize = UDim2.fromOffset(0, v9),
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                    },
                    {
                        Content = React.createElement(
                            SduiFeatureEntryPoint,
                            {
                                shouldDisplayLoading = false,
                                shouldDisplayError = false,
                                appPage = SearchAutocompleteSurface,
                                configKey = getSearchAutocompleteConfigKey(current_2),
                                Position = UDim2.fromOffset(0, XSmall),
                                Size = UDim2.new(1, 0, 0, 0),
                                AutomaticSize = Enum.AutomaticSize.Y,
                                additionalAnalyticsData = {prefix = current_2},
                                ref = v2,
                            }
                        ),
                    }
                ),
            }
        )
    end)
)