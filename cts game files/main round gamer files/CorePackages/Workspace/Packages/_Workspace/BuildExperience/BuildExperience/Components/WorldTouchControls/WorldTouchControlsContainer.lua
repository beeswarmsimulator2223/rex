-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.WorldTouchControls.WorldTouchControlsContainer
-- Decompile time: 6.81 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local GetLibraryStore = require(BuildExperience.Stores.GetLibraryStore)
local WorldTouchControlsView = require(script.Parent.WorldTouchControlsView)

require(BuildExperience.WorldTouchControls.createWorldTouchInput)

local useWorldTouchControlsViewModel = require(script.Parent.useWorldTouchControlsViewModel)

local function toRect(a1) -- Line: 24; types: a1: userdata?
    if a1 == nil then
        return nil
    end

    return Rect.new(a1.AbsolutePosition, a1.AbsolutePosition + a1.AbsoluteSize)
end

local function getControlsArea(a1, a2, a3, a4)
    -- Line: 31
    -- types: a1: userdata?, a2: number?, a3: number?, a4: userdata?
    if a1 == nil then
        return nil
    end

    local Min = if a4 == nil then Vector2.zero else a4.Min
    local v1 = math.max(a1.Min.Y, if a4 == nil then (-1 / 0) else a4.Min.Y)
    local v2 = math.max(a1.Min.X, if a4 == nil then (-1 / 0) else a4.Min.X)

    return Rect.new((Vector2.new(v2, v1)) - Min, (Vector2.new(math.max(v2, (math.min(a1.Max.X, a3 or (1 / 0), if a4 == nil then (1 / 0) else a4.Max.X))), (math.max(v1, (math.min(a1.Max.Y, a2 or (1 / 0), if a4 == nil then (1 / 0) else a4.Max.Y)))))) - Min)
end

local function useScreenRect(a1) -- Line: 45; upvalues: React (val), toRect (val); types: a1: userdata?
    local v1, u13 = React.useState(if a1 ~= nil then Rect.new(a1.AbsolutePosition, a1.AbsolutePosition + a1.AbsoluteSize) else nil)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 47; upvalues: a1 (val), u13 (val), toRect (upval)
            if a1 == nil then
                u13(nil)
                return nil
            end

            local function update() -- Line: 52; upvalues: u13 (upval), toRect (upval), a1 (upval)
                u13(toRect(a1))
            end

            u13(toRect(a1))

            local u11 = {}
            local v1 = (a1:GetPropertyChangedSignal("AbsolutePosition")):Connect(update)
            local PropertyChangedSignal_2 = a1:GetPropertyChangedSignal("AbsoluteSize")
            u11[1] = v1
            u11[2] = PropertyChangedSignal_2:Connect(update)

            return function() -- Line: 60; upvalues: u11 (val)
                for i, j in u11 do
                    j:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end

return function(a1)
    -- Line: 69
    -- upvalues: GetLibraryStore (val), SignalsReact (val), useScreenRect (val), useWorldTouchControlsViewModel (val)
    -- upvalues: React (val), FocusNavigationUtils (val), WorldTouchControlsView (val), getControlsArea (val)
    -- types: a1: table
    local v1 = GetLibraryStore()
    local v2 = SignalsReact.useSignalState(v1.getIsOpen)
    local v3 = SignalsReact.useSignalState(v1.getWorldViewportRect)
    local v4 = SignalsReact.useSignalState(v1.getWorldChatTop)
    local v5 = SignalsReact.useSignalState(v1.getWorldChatLeft)
    local v6 = SignalsReact.useSignalState(v1.getWorldCutoutTransitioning)
    local v7 = SignalsReact.useSignalState(v1.getWorldCameraSettling)
    local v8 = useScreenRect(a1.screen)
    local userInputService = a1.userInputService or game:GetService("UserInputService")
    local TouchEnabled = not v2

    if TouchEnabled then
        TouchEnabled = userInputService.TouchEnabled

        if TouchEnabled then
            TouchEnabled = false

            if v3 ~= nil then
                TouchEnabled = not v6 and not v7
            end
        end
    end

    local v9 = useWorldTouchControlsViewModel({
        stickRadius = 56,
        touchInput = a1.touchInput,
        isVisible = TouchEnabled,
        userInputService = a1.userInputService,
    })

    return React.createElement(
        FocusNavigationUtils.FocusRoot,
        {
            isAutoFocusRoot = true,
            surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp,
            isFocusable = TouchEnabled,
        },
        {
            Controls = React.createElement(
                WorldTouchControlsView,
                {
                    stickRadius = 56,
                    isVisible = TouchEnabled,
                    area = getControlsArea(v3, v4, v5, v8),
                    knobOffset = v9.knobOffset,
                    opacity = v9.opacity,
                    onStickInputBegan = v9.onStickInputBegan,
                    onRaiseInputBegan = v9.onRaiseInputBegan,
                    onLowerInputBegan = v9.onLowerInputBegan,
                }
            ),
        }
    )
end