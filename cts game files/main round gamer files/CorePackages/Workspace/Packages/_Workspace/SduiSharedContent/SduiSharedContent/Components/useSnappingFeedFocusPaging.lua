-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useSnappingFeedFocusPaging
-- Decompile time: 52.21 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationEventNameEnum = (require(Parent.FocusNavigationUtils)).FocusNavigationEventNameEnum
local u31 = {
    [Enum.KeyCode.DPadUp] = -1,
    [Enum.KeyCode.Up] = -1,
    [Enum.KeyCode.DPadDown] = 1,
    [Enum.KeyCode.Down] = 1,
}
local u40 = {
    [Enum.KeyCode.PageUp] = -1,
    [Enum.KeyCode.LeftBracket] = -1,
    [Enum.KeyCode.PageDown] = 1,
    [Enum.KeyCode.RightBracket] = 1,
}

local function resolvePageStep(a1) -- Line: 102; upvalues: u31 (val), u40 (val)
    local v1 = u31[a1]

    if v1 then
        return {onlyAtEdge = true, step = v1}
    end

    local v2 = u40[a1]

    if v2 then
        return {onlyAtEdge = false, step = v2}
    end

    return nil
end

local function isStillHeld(a1, a2) -- Line: 126; types: a1: table, a2: userdata
    local Y

    if a1.keyCode ~= nil then
        if a1.inputType == Enum.UserInputType.Keyboard then
            return a2:IsKeyDown(a1.keyCode)
        end

        return a2:IsGamepadButtonDown(a1.inputType, a1.keyCode)
    end

    for i, j in a2:GetGamepadState(a1.inputType) do
        if j.KeyCode == Enum.KeyCode.Thumbstick1 then
            Y = j.Position.Y
            return (if not (Y >= 0.7) then if not (Y <= -0.7) then nil else 1 else -1) == a1.step
        end
    end

    return false
end

local function findNextPageIndex(a1, a2, a3) -- Line: 159; types: a1: table, a2: number, a3: number
    local v1
    local v2 = nil
    local v3 = nil
    local v4 = nil
    local v5, v6 = a2, a3

    for i in a1, v3, v4 do
        v1 = (i - v5) * v6

        if v1 > 0 then
            if v2 == nil or v1 < (v2 - v5) * v6 then
                v2 = i
            end
        end
    end

    return v2
end

local function getSelection() -- Line: 171; upvalues: GuiService (val)
    local SelectedCoreObject = GuiService.SelectedCoreObject

    if SelectedCoreObject then
        return SelectedCoreObject, true
    end

    return GuiService.SelectedObject, false
end

local function isNavigationEnabled(a1)
    -- Line: 180
    -- upvalues: UserInputService (val), GuiService (val)
    -- types: a1: boolean
    if UserInputService:GetFocusedTextBox() ~= nil then
        return false
    end

    if a1 then
        return GuiService.CoreGuiNavigationEnabled
    end

    return GuiService.GuiNavigationEnabled
end

local function setSelection(a1, a2) -- Line: 192; upvalues: GuiService (val); types: a1: userdata, a2: boolean
    if a2 then
        GuiService.SelectedCoreObject = a1
        return
    end

    GuiService.SelectedObject = a1
end

local function findPageIndex(a1, a2) -- Line: 200; types: a1: table, a2: userdata?
    if a2 == nil then
        return nil
    end

    for i, j in a1 do
        if a2 ~= j and not a2:IsDescendantOf(j) then
            continue
        end

        return i
    end

    return nil
end

local function isShownWithin(a1, a2) -- Line: 212; types: a1: userdata, a2: userdata
    local Parent = a1
    local v1 = a2

    while Parent do
        if Parent == v1 then
            break
        end

        if Parent:IsA("GuiObject") and not Parent.Visible then
            return false
        end

        Parent = Parent.Parent
    end

    return Parent == v1
end

local function findFirstSelectable(a1) -- Line: 224; upvalues: isShownWithin (val); types: a1: userdata
    local v1 = nil

    for i, j in a1:GetDescendants() do
        if j:IsA("GuiObject") and j.Selectable and isShownWithin(j, a1) then
            if v1 == nil
                or j.AbsolutePosition.Y < v1.AbsolutePosition.Y
                or j.AbsolutePosition.Y == v1.AbsolutePosition.Y
                    and j.AbsolutePosition.X < v1.AbsolutePosition.X then
                v1 = j
            end
        end
    end

    return v1
end

return {
    useSnappingFeedFocusPaging = function(a1)
        -- Line: 243
        -- upvalues: React (val), FocusNavigationEventNameEnum (val), GuiService (val), findFirstSelectable (val)
        -- upvalues: UserInputService (val), findNextPageIndex (val), findPageIndex (val), RunService (val)
        -- upvalues: isStillHeld (val), resolvePageStep (val), ReactFocusNavigation (val)
        -- types: a1: table
        local pageFramesRef = a1.pageFramesRef
        local u5 = React.useRef(a1)
        u5.current = a1
        local u9 = React.useRef(nil)
        local v1 = React.useMemo(
            function() -- Line: 253; upvalues: u9 (val), FocusNavigationEventNameEnum (upval)
                local function pageOnRelease(a1) -- Line: 254; upvalues: u9 (upval); types: a1: number
                    return function(a1_2) -- Line: 255; upvalues: u9 (upval), a1 (val)
                        a1_2:cancel()

                        local eventData = a1_2.eventData

                        if eventData
                            and eventData.UserInputState == Enum.UserInputState.End
                            and eventData.UserInputType ~= Enum.UserInputType.Keyboard then
                            local current = u9.current

                            if current then
                                current(a1)
                            end
                        end
                    end
                end

                local v1 = {}
                local ScrollUp = FocusNavigationEventNameEnum.ScrollUp
                local v2 = {}
                local u5 = -1

                function v2.handler(a1) -- Line: 255; upvalues: u9 (upval), u5 (val)
                    a1:cancel()

                    local eventData = a1.eventData

                    if eventData
                        and eventData.UserInputState == Enum.UserInputState.End
                        and eventData.UserInputType ~= Enum.UserInputType.Keyboard then
                        local current = u9.current

                        if current then
                            current(u5)
                        end
                    end
                end

                v1[ScrollUp] = v2
                local ScrollDown = FocusNavigationEventNameEnum.ScrollDown
                v2 = {}
                local u10 = 1

                function v2.handler(a1) -- Line: 255; upvalues: u9 (upval), u10 (val)
                    a1:cancel()

                    local eventData = a1.eventData

                    if eventData
                        and eventData.UserInputState == Enum.UserInputState.End
                        and eventData.UserInputType ~= Enum.UserInputType.Keyboard then
                        local current = u9.current

                        if current then
                            current(u10)
                        end
                    end
                end

                v1[ScrollDown] = v2

                return v1
            end,
            {}
        )
        local v2 = {pageFramesRef}

        React.useEffect(
            function()
                -- Line: 276
                -- upvalues: u5 (val), pageFramesRef (val), GuiService (upval), findFirstSelectable (upval)
                -- upvalues: UserInputService (upval), findNextPageIndex (upval), findPageIndex (upval), u9 (val)
                -- upvalues: RunService (upval), isStillHeld (upval), resolvePageStep (upval)
                local function getDisplayedPage() -- Line: 277; upvalues: u5 (upval), pageFramesRef (upval)
                    local v1 = u5.current.getDisplayedIndex()
                    return v1, pageFramesRef.current[v1]
                end

                local u1 = {}
                local Frame = Instance.new("Frame")
                Frame.Name = "SnappingFeedHiddenSelection"
                Frame.BackgroundTransparency = 1
                Frame.BorderSizePixel = 0
                Frame.Size = UDim2.fromScale(1, 1)

                local function makeSelectable(a1) -- Line: 294; upvalues: Frame (val), u1 (val); types: a1: userdata
                    a1.Selectable = true
                    a1.SelectionImageObject = Frame
                    u1[a1] = true
                end

                local SelectedCoreObject = GuiService.SelectedCoreObject
                local SelectedObject = if not SelectedCoreObject then
                    GuiService.SelectedObject
                else
                    SelectedCoreObject
                local u18 = {}
                local u19 = {}
                local u20 = {}
                local u21 = {}

                local function focusPage(a1, a2)
                    -- Line: 313
                    -- upvalues: findFirstSelectable (upval), Frame (val), u1 (val), GuiService (upval)
                    -- upvalues: SelectedObject (ref), u18 (val)
                    -- types: a1: userdata, a2: boolean
                    local v1 = findFirstSelectable(a1)

                    if v1 == nil then
                        a1.Selectable = true
                        a1.SelectionImageObject = Frame
                        u1[a1] = true
                    end

                    local v2 = v1 or a1

                    if not a2 then
                        GuiService.SelectedObject = v2
                    else
                        GuiService.SelectedCoreObject = v2
                    end

                    SelectedObject = v2

                    for i in u18 do
                        u18[i] = v2
                    end
                end

                local u26 = nil
                local u27 = false
                local u28 = true
                local u29 = (-1 / 0)
                local u30 = {}

                local function markWatchedPageStale() -- Line: 335; upvalues: u28 (ref)
                    u28 = true
                end

                local function watch(a1)
                    -- Line: 338
                    -- upvalues: u30 (ref), u26 (ref), u28 (ref), markWatchedPageStale (val)
                    -- types: a1: userdata?
                    for i, j in u30 do
                        j:Disconnect()
                    end

                    u30 = {}
                    u26 = a1
                    u28 = true

                    if a1 then
                        table.insert(u30, (a1.DescendantAdded:Connect(markWatchedPageStale)))
                        table.insert(u30, (a1.DescendantRemoving:Connect(markWatchedPageStale)))
                    end
                end

                local function updateSelectablePages(a1)
                    -- Line: 351
                    -- upvalues: UserInputService (upval), getDisplayedPage (val), u26 (ref), watch (val), u28 (ref)
                    -- upvalues: u29 (ref), u27 (ref), findFirstSelectable (upval), Frame (val), u1 (val)
                    -- types: a1: userdata?
                    local v1 = nil

                    if (UserInputService:GetLastInputType()) ~= Enum.UserInputType.Touch then
                        v1 = select(2, getDisplayedPage())
                    end

                    if v1 ~= u26 then
                        watch(v1)
                    end

                    local v2 = os.clock()

                    if u26 then
                        if u28 or 0.25 <= v2 - u29 then
                            u28 = false
                            u29 = v2
                            u27 = findFirstSelectable(u26) == nil
                        end
                    end

                    local v3 = if not u27 then nil else u26

                    if v3 then
                        v3.Selectable = true
                        v3.SelectionImageObject = Frame
                        u1[v3] = true
                    end

                    for i in u1 do
                        if i ~= a1 and i ~= v3 then
                            i.Selectable = false
                            i.SelectionImageObject = nil
                            u1[i] = nil
                        end
                    end
                end

                local function pageFrom(a1, a2, a3)
                    -- Line: 379
                    -- upvalues: UserInputService (upval), GuiService (upval), findNextPageIndex (upval)
                    -- upvalues: pageFramesRef (upval), findFirstSelectable (upval), Frame (val), u1 (val)
                    -- upvalues: SelectedObject (ref), u18 (val), u5 (upval)
                    -- types: a1: number, a2: number, a3: boolean
                    if not (if UserInputService:GetFocusedTextBox() == nil then
                        if not a3 then
                            GuiService.GuiNavigationEnabled
                        else
                            GuiService.CoreGuiNavigationEnabled
                    else
                        false) then
                        return
                    end

                    local v1 = findNextPageIndex(pageFramesRef.current, a1, a2)
                    local v2 = if not v1 then nil else pageFramesRef.current[v1]

                    if v1 and v2 and v2.Parent then
                        local v3 = findFirstSelectable(v2)

                        if v3 == nil then
                            v2.Selectable = true
                            v2.SelectionImageObject = Frame
                            u1[v2] = true
                        end

                        local v4 = v3 or v2

                        if not a3 then
                            GuiService.SelectedObject = v4
                        else
                            GuiService.SelectedCoreObject = v4
                        end

                        SelectedObject = v4

                        for i in u18 do
                            u18[i] = v4
                        end

                        u5.current.scrollToIndex(v1)
                    end
                end

                function u9.current(a1)
                    -- Line: 393
                    -- upvalues: GuiService (upval), findPageIndex (upval), pageFramesRef (upval), u5 (upval)
                    -- upvalues: pageFrom (val)
                    -- types: a1: number
                    local SelectedObject, v1
                    local SelectedCoreObject = GuiService.SelectedCoreObject

                    if not SelectedCoreObject then
                        SelectedObject = GuiService.SelectedObject
                        v1 = false
                    else
                        SelectedObject = SelectedCoreObject
                        v1 = true
                    end

                    local v2 = findPageIndex(pageFramesRef.current, SelectedObject)

                    if v2 == nil then
                        return
                    end

                    local v3 = u5.current.getDisplayedIndex()
                    pageFrom(if not pageFramesRef.current[v3] then v2 else v3, a1, v1)
                end

                local u38 = nil
                local u39 = {}
                u39[true] = GuiService.SelectedCoreObject
                u39[false] = GuiService.SelectedObject

                local function onSelectionChanged(a1, a2)
                    -- Line: 412
                    -- upvalues: u39 (val), findPageIndex (upval), pageFramesRef (upval), u5 (upval)
                    -- upvalues: UserInputService (upval), GuiService (upval), findFirstSelectable (upval), Frame (val)
                    -- upvalues: u1 (val), SelectedObject (ref), u18 (val)
                    -- types: a1: userdata?, a2: boolean
                    local v1 = u39[a2]
                    u39[a2] = a1
                    local v2 = findPageIndex(pageFramesRef.current, a1)

                    if v2 == nil then
                        return
                    end

                    local v3 = u5.current.getDisplayedIndex()
                    local v4 = v3
                    local v5 = pageFramesRef.current[v3]
                    v3 = findPageIndex(pageFramesRef.current, v1)

                    if v3 == v2 and v2 ~= v4 then
                        return
                    end

                    if v3 == nil
                        and v5
                        and v2 ~= v4
                        and (if UserInputService:GetFocusedTextBox() == nil then
                            if not a2 then
                                GuiService.GuiNavigationEnabled
                            else
                                GuiService.CoreGuiNavigationEnabled
                        else
                            false) then
                        local v6 = findFirstSelectable(v5)

                        if v6 == nil then
                            v5.Selectable = true
                            v5.SelectionImageObject = Frame
                            u1[v5] = true
                        end

                        local v7 = v6 or v5

                        if not a2 then
                            GuiService.SelectedObject = v7
                        else
                            GuiService.SelectedCoreObject = v7
                        end

                        SelectedObject = v7

                        for i in u18 do
                            u18[i] = v7
                        end

                        return
                    end

                    u5.current.scrollToIndex(v2)
                end

                local function bringFocusOnScreen(a1, a2)
                    -- Line: 436
                    -- upvalues: u5 (upval), pageFramesRef (upval), UserInputService (upval), GuiService (upval)
                    -- upvalues: findFirstSelectable (upval), Frame (val), u1 (val), SelectedObject (ref), u18 (val)
                    -- types: a1: number, a2: boolean
                    local v1 = u5.current.getDisplayedIndex()
                    local v2 = pageFramesRef.current[v1]

                    if v2 ~= nil and a1 ~= v1 then
                        if if UserInputService:GetFocusedTextBox() == nil then
                            if not a2 then
                                GuiService.GuiNavigationEnabled
                            else
                                GuiService.CoreGuiNavigationEnabled
                        else
                            false then
                            v1 = findFirstSelectable(v2)

                            if v1 == nil then
                                v2.Selectable = true
                                v2.SelectionImageObject = Frame
                                u1[v2] = true
                            end

                            local v3 = v1 or v2

                            if not a2 then
                                GuiService.SelectedObject = v3
                            else
                                GuiService.SelectedCoreObject = v3
                            end

                            SelectedObject = v3

                            for i in u18 do
                                u18[i] = v3
                            end
                        end

                        return true
                    end

                    return false
                end

                local u56 = (GuiService:GetPropertyChangedSignal("SelectedObject")):Connect(function()
                    -- Line: 446
                    -- upvalues: onSelectionChanged (val), GuiService (upval)
                    onSelectionChanged(GuiService.SelectedObject, false)
                end)
                local u65 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(function()
                    -- Line: 450
                    -- upvalues: onSelectionChanged (val), GuiService (upval)
                    onSelectionChanged(GuiService.SelectedCoreObject, true)
                end)

                local function onDirectionPressed(a1, a2, a3)
                    -- Line: 454
                    -- upvalues: GuiService (upval), u38 (ref), findPageIndex (upval), pageFramesRef (upval), u5 (upval)
                    -- upvalues: UserInputService (upval), findFirstSelectable (upval), Frame (val), u1 (val)
                    -- upvalues: SelectedObject (ref), u18 (val), RunService (upval), pageFrom (val)
                    -- types: a1: number
                    local SelectedObject_2, u9, v1
                    local SelectedCoreObject = GuiService.SelectedCoreObject

                    if not SelectedCoreObject then
                        SelectedObject_2 = GuiService.SelectedObject
                        u9 = false
                    else
                        SelectedObject_2 = SelectedCoreObject
                        u9 = true
                    end

                    u38 = {
                        isFirst = false,
                        step = a1,
                        keyCode = a2,
                        inputType = a3,
                        lastSelection = SelectedObject_2,
                        unmovedSince = os.clock(),
                    }
                    local u21 = findPageIndex(pageFramesRef.current, SelectedObject_2)

                    if u21 == nil then
                        return
                    end

                    local v2 = u5.current.getDisplayedIndex()
                    local v3 = pageFramesRef.current[v2]

                    if v3 == nil then
                        v1 = false
                    elseif u21 ~= v2 then
                        if if UserInputService:GetFocusedTextBox() == nil then
                            if not u9 then
                                GuiService.GuiNavigationEnabled
                            else
                                GuiService.CoreGuiNavigationEnabled
                        else
                            false then
                            v2 = findFirstSelectable(v3)

                            if v2 == nil then
                                v3.Selectable = true
                                v3.SelectionImageObject = Frame
                                u1[v3] = true
                            end

                            local v4 = v2 or v3

                            if not u9 then
                                GuiService.SelectedObject = v4
                            else
                                GuiService.SelectedCoreObject = v4
                            end

                            SelectedObject = v4

                            for i in u18 do
                                u18[i] = v4
                            end
                        end

                        v1 = true
                    else
                        v1 = false
                    end

                    if v1 or SelectedObject_2 ~= SelectedObject then
                        return
                    end

                    RunService.Heartbeat:Once(function()
                        -- Line: 474
                        -- upvalues: GuiService (upval), SelectedObject_2 (val), pageFrom (upval), u21 (val), a1 (val)
                        -- upvalues: u9 (val)
                        local SelectedCoreObject = GuiService.SelectedCoreObject

                        if (if not SelectedCoreObject then GuiService.SelectedObject else SelectedCoreObject)
                            == SelectedObject_2 then
                            pageFrom(u21, a1, u9)
                        end
                    end)
                end

                local u72 = RunService.Heartbeat:Connect(function()
                    -- Line: 481
                    -- upvalues: GuiService (upval), SelectedObject (ref), updateSelectablePages (val), u38 (ref)
                    -- upvalues: findPageIndex (upval), pageFramesRef (upval), u5 (upval), pageFrom (val)
                    -- upvalues: isStillHeld (upval), UserInputService (upval)
                    local SelectedObject_2, v1, v2, v3, v4
                    local SelectedCoreObject = GuiService.SelectedCoreObject
                    SelectedObject = if not SelectedCoreObject then
                        GuiService.SelectedObject
                    else
                        SelectedCoreObject

                    updateSelectablePages(SelectedObject_2)

                    local v5 = u38

                    if v5 == nil then
                        return
                    end

                    local v6 = os.clock()

                    if SelectedObject_2 == v5.lastSelection then
                        local v7 = if not v5.isFirst then 0.6 else 0.25

                        if not (v6 - v5.unmovedSince < v7) then
                            v5.unmovedSince = v6
                            v5.isFirst = false
                            v1 = true
                        else
                            v1 = false
                        end
                    else
                        v5.lastSelection = SelectedObject_2
                        v5.unmovedSince = v6
                        v5.isFirst = false
                        v1 = false
                    end

                    if not v5.isReleased then
                        if v1 then
                            local SelectedObject_4

                            if not isStillHeld(v5, UserInputService) then
                                u38 = nil
                                return
                            end

                            local step_2 = v5.step
                            local SelectedCoreObject_3 = GuiService.SelectedCoreObject

                            if not SelectedCoreObject_3 then
                                SelectedObject_4 = GuiService.SelectedObject
                                v2 = false
                            else
                                SelectedObject_4 = SelectedCoreObject_3
                                v2 = true
                            end

                            v3 = findPageIndex(pageFramesRef.current, SelectedObject_4)

                            if v3 == nil then
                                return
                            end

                            v4 = u5.current.getDisplayedIndex()
                            pageFrom(if not pageFramesRef.current[v4] then v3 else v4, step_2, v2)
                        end

                        return
                    end

                    if v1 or not v5.isFirst then
                        u38 = nil
                    end

                    if v1 then
                        local SelectedObject_3
                        local step = v5.step
                        local SelectedCoreObject_2 = GuiService.SelectedCoreObject

                        if not SelectedCoreObject_2 then
                            SelectedObject_3 = GuiService.SelectedObject
                            v2 = false
                        else
                            SelectedObject_3 = SelectedCoreObject_2
                            v2 = true
                        end

                        v3 = findPageIndex(pageFramesRef.current, SelectedObject_3)

                        if v3 == nil then
                            return
                        end

                        v4 = u5.current.getDisplayedIndex()
                        pageFrom(if not pageFramesRef.current[v4] then v3 else v4, step, v2)
                    end
                end)
                local u78 = UserInputService.InputBegan:Connect(function(a1)
                    -- Line: 509
                    -- upvalues: resolvePageStep (upval), onDirectionPressed (val), GuiService (upval)
                    -- upvalues: findPageIndex (upval), pageFramesRef (upval), u5 (upval), pageFrom (val)
                    -- types: a1: userdata
                    local SelectedObject, v1
                    local v2 = resolvePageStep(a1.KeyCode)

                    if v2 == nil then
                        return
                    end

                    if v2.onlyAtEdge then
                        onDirectionPressed(v2.step, a1.KeyCode, a1.UserInputType)
                        return
                    end

                    local step = v2.step
                    local SelectedCoreObject = GuiService.SelectedCoreObject

                    if not SelectedCoreObject then
                        SelectedObject = GuiService.SelectedObject
                        v1 = false
                    else
                        SelectedObject = SelectedCoreObject
                        v1 = true
                    end

                    local v3 = findPageIndex(pageFramesRef.current, SelectedObject)

                    if v3 == nil then
                        return
                    end

                    local v4 = u5.current.getDisplayedIndex()
                    pageFrom(if not pageFramesRef.current[v4] then v3 else v4, step, v1)
                end)
                local u84 = UserInputService.InputChanged:Connect(function(a1)
                    -- Line: 521
                    -- upvalues: u19 (val), u20 (val), u18 (val), SelectedObject (ref), u21 (val), u38 (ref)
                    -- upvalues: GuiService (upval), findPageIndex (upval), pageFramesRef (upval), u5 (upval)
                    -- upvalues: UserInputService (upval), findFirstSelectable (upval), Frame (val), u1 (val)
                    -- types: a1: userdata
                    local v1

                    if a1.KeyCode ~= Enum.KeyCode.Thumbstick1 then
                        return
                    end

                    local UserInputType = a1.UserInputType
                    local Y = a1.Position.Y

                    if (math.abs(Y)) < 0.2 then
                        u19[UserInputType] = true
                        u20[UserInputType] = nil
                    elseif u19[UserInputType] ~= false then
                        u19[UserInputType] = false
                        u18[UserInputType] = SelectedObject
                    end

                    if (if not (Y >= 0.7) then if not (Y <= -0.7) then nil else 1 else -1) == nil
                        and u20[UserInputType] ~= nil
                        and u21[UserInputType] then
                        u18[UserInputType] = SelectedObject
                    end

                    u21[UserInputType] = v1 ~= nil
                    local v2 = u38
                    local v3 = false

                    if v2 ~= nil then
                        v3 = false

                        if v2.keyCode == nil then
                            v3 = v2.inputType == UserInputType
                        end
                    end

                    if v1 ~= nil then
                        local SelectedCoreObject, SelectedObject_2, v4, v5, v6, v7, v8, v9

                        if v2 == nil then
                            v7 = u20[UserInputType]

                            if v7 ~= nil and v7 ~= v1 then
                                u18[UserInputType] = SelectedObject
                            end

                            u38 = {
                                isFirst = true,
                                step = v1,
                                inputType = UserInputType,
                                lastSelection = u18[UserInputType],
                                unmovedSince = os.clock(),
                            }
                            SelectedCoreObject = GuiService.SelectedCoreObject

                            if not SelectedCoreObject then
                                SelectedObject_2 = GuiService.SelectedObject
                                v8 = false
                            else
                                SelectedObject_2 = SelectedCoreObject
                                v8 = true
                            end

                            v9 = findPageIndex(pageFramesRef.current, SelectedObject_2)

                            if v9 then
                                v5 = u5.current.getDisplayedIndex()
                                v4 = pageFramesRef.current[v5]

                                if v4 ~= nil
                                    and v9 ~= v5
                                    and (if UserInputService:GetFocusedTextBox() == nil then
                                        if not v8 then
                                            GuiService.GuiNavigationEnabled
                                        else
                                            GuiService.CoreGuiNavigationEnabled
                                    else
                                        false) then
                                    v5 = findFirstSelectable(v4)

                                    if v5 == nil then
                                        v4.Selectable = true
                                        v4.SelectionImageObject = Frame
                                        u1[v4] = true
                                    end

                                    v6 = v5 or v4

                                    if not v8 then
                                        GuiService.SelectedObject = v6
                                    else
                                        GuiService.SelectedCoreObject = v6
                                    end

                                    SelectedObject = v6

                                    for i in u18 do
                                        u18[i] = v6
                                    end
                                end
                            end
                        elseif not v3 then
                            v7 = u20[UserInputType]

                            if v7 ~= nil and v7 ~= v1 then
                                u18[UserInputType] = SelectedObject
                            end

                            u38 = {
                                isFirst = true,
                                step = v1,
                                inputType = UserInputType,
                                lastSelection = u18[UserInputType],
                                unmovedSince = os.clock(),
                            }
                            SelectedCoreObject = GuiService.SelectedCoreObject

                            if not SelectedCoreObject then
                                SelectedObject_2 = GuiService.SelectedObject
                                v8 = false
                            else
                                SelectedObject_2 = SelectedCoreObject
                                v8 = true
                            end

                            v9 = findPageIndex(pageFramesRef.current, SelectedObject_2)

                            if v9 then
                                v5 = u5.current.getDisplayedIndex()
                                v4 = pageFramesRef.current[v5]

                                if v4 ~= nil
                                    and v9 ~= v5
                                    and (if UserInputService:GetFocusedTextBox() == nil then
                                        if not v8 then
                                            GuiService.GuiNavigationEnabled
                                        else
                                            GuiService.CoreGuiNavigationEnabled
                                    else
                                        false) then
                                    v5 = findFirstSelectable(v4)

                                    if v5 == nil then
                                        v4.Selectable = true
                                        v4.SelectionImageObject = Frame
                                        u1[v4] = true
                                    end

                                    v6 = v5 or v4

                                    if not v8 then
                                        GuiService.SelectedObject = v6
                                    else
                                        GuiService.SelectedCoreObject = v6
                                    end

                                    SelectedObject = v6

                                    for j in u18 do
                                        u18[j] = v6
                                    end
                                end
                            end
                        elseif v2.step ~= v1 then
                            v7 = u20[UserInputType]

                            if v7 ~= nil and v7 ~= v1 then
                                u18[UserInputType] = SelectedObject
                            end

                            u38 = {
                                isFirst = true,
                                step = v1,
                                inputType = UserInputType,
                                lastSelection = u18[UserInputType],
                                unmovedSince = os.clock(),
                            }
                            SelectedCoreObject = GuiService.SelectedCoreObject

                            if not SelectedCoreObject then
                                SelectedObject_2 = GuiService.SelectedObject
                                v8 = false
                            else
                                SelectedObject_2 = SelectedCoreObject
                                v8 = true
                            end

                            v9 = findPageIndex(pageFramesRef.current, SelectedObject_2)

                            if v9 then
                                v5 = u5.current.getDisplayedIndex()
                                v4 = pageFramesRef.current[v5]

                                if v4 ~= nil
                                    and v9 ~= v5
                                    and (if UserInputService:GetFocusedTextBox() == nil then
                                        if not v8 then
                                            GuiService.GuiNavigationEnabled
                                        else
                                            GuiService.CoreGuiNavigationEnabled
                                    else
                                        false) then
                                    v5 = findFirstSelectable(v4)

                                    if v5 == nil then
                                        v4.Selectable = true
                                        v4.SelectionImageObject = Frame
                                        u1[v4] = true
                                    end

                                    v6 = v5 or v4

                                    if not v8 then
                                        GuiService.SelectedObject = v6
                                    else
                                        GuiService.SelectedCoreObject = v6
                                    end

                                    SelectedObject = v6

                                    for k in u18 do
                                        u18[k] = v6
                                    end
                                end
                            end
                        elseif v2.isReleased then
                            v7 = u20[UserInputType]

                            if v7 ~= nil and v7 ~= v1 then
                                u18[UserInputType] = SelectedObject
                            end

                            u38 = {
                                isFirst = true,
                                step = v1,
                                inputType = UserInputType,
                                lastSelection = u18[UserInputType],
                                unmovedSince = os.clock(),
                            }
                            SelectedCoreObject = GuiService.SelectedCoreObject

                            if not SelectedCoreObject then
                                SelectedObject_2 = GuiService.SelectedObject
                                v8 = false
                            else
                                SelectedObject_2 = SelectedCoreObject
                                v8 = true
                            end

                            v9 = findPageIndex(pageFramesRef.current, SelectedObject_2)

                            if v9 then
                                v5 = u5.current.getDisplayedIndex()
                                v4 = pageFramesRef.current[v5]

                                if v4 ~= nil
                                    and v9 ~= v5
                                    and (if UserInputService:GetFocusedTextBox() == nil then
                                        if not v8 then
                                            GuiService.GuiNavigationEnabled
                                        else
                                            GuiService.CoreGuiNavigationEnabled
                                    else
                                        false) then
                                    v5 = findFirstSelectable(v4)

                                    if v5 == nil then
                                        v4.Selectable = true
                                        v4.SelectionImageObject = Frame
                                        u1[v4] = true
                                    end

                                    v6 = v5 or v4

                                    if not v8 then
                                        GuiService.SelectedObject = v6
                                    else
                                        GuiService.SelectedCoreObject = v6
                                    end

                                    SelectedObject = v6

                                    for n in u18 do
                                        u18[n] = v6
                                    end
                                end
                            end
                        end
                    elseif v2 and v3 then
                        if not v2.isFirst then
                            u38 = nil
                        else
                            v2.isReleased = true
                        end
                    end

                    if v1 ~= nil then
                        u20[UserInputType] = v1
                    end
                end)
                local u90 = UserInputService.InputEnded:Connect(function(a1)
                    -- Line: 585
                    -- upvalues: u38 (ref)
                    -- types: a1: userdata
                    local v1 = u38

                    if v1 ~= nil and a1.UserInputType == v1.inputType then
                        if a1.KeyCode == v1.keyCode then
                            u38 = nil
                            return
                        end

                        if v1.keyCode == nil and a1.KeyCode == Enum.KeyCode.Thumbstick1 then
                            if v1.isFirst then
                                v1.isReleased = true
                                return
                            end

                            u38 = nil
                        end
                    end
                end)

                return function()
                    -- Line: 603
                    -- upvalues: u56 (val), u65 (val), u72 (val), u78 (val), u84 (val), u90 (val), u30 (ref), u26 (ref)
                    -- upvalues: u28 (ref), u1 (val), Frame (val), u9 (upval)
                    u56:Disconnect()
                    u65:Disconnect()
                    u72:Disconnect()
                    u78:Disconnect()
                    u84:Disconnect()
                    u90:Disconnect()

                    for i, j in u30 do
                        j:Disconnect()
                    end

                    u30 = {}
                    u26 = nil
                    u28 = true

                    for k in u1 do
                        k.Selectable = false
                        k.SelectionImageObject = nil
                    end

                    Frame:Destroy()

                    u9.current = nil
                end
            end,
            v2
        )

        return ReactFocusNavigation.useEventHandlerMap(v1, a1.scrollingFrameRef)
    end,
    resolvePageStep = resolvePageStep,
    resolveThumbstickStep = function(a1) -- Line: 115; types: a1: number
        if a1 >= 0.7 then
            return -1
        end

        if a1 <= -0.7 then
            return 1
        end

        return nil
    end,
    findNextPageIndex = findNextPageIndex,
    isStillHeld = isStillHeld,
    advanceHeld = function(a1, a2, a3) -- Line: 142; types: a1: table, a2: userdata?, a3: number
        if a2 ~= a1.lastSelection then
            a1.lastSelection = a2
            a1.unmovedSince = a3
            a1.isFirst = false

            return false
        end

        local v1 = if not a1.isFirst then 0.6 else 0.25

        if a3 - a1.unmovedSince < v1 then
            return false
        end

        a1.unmovedSince = a3
        a1.isFirst = false

        return true
    end,
}