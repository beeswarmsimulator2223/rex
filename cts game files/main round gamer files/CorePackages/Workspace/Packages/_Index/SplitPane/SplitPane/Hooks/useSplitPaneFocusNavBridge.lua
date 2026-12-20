-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Hooks.useSplitPaneFocusNavBridge
-- Decompile time: 7.89 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local GuiService = game:GetService("GuiService")
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local SplitPaneStore = require(script.Parent.Parent.Stores.SplitPaneStore)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useRegistryEntry = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry

local function getSelectionGroupRowContainer(a1) -- Line: 44; types: a1: userdata
    local Parent = a1.Parent

    while Parent ~= nil do
        if Parent:IsA("ScrollingFrame") then
            return Parent
        end

        if Parent:IsA("GuiObject") and Parent.SelectionGroup then
            return Parent
        end

        Parent = Parent.Parent
    end

    return nil
end

local function getRowBandContainer(a1, a2) -- Line: 63; types: a1: userdata, a2: userdata
    local Y_3, v1, v2
    local Y = a1.AbsolutePosition.Y
    local v3 = Y + a1.AbsoluteSize.Y
    local Y_2 = a1.AbsoluteSize.Y
    local v4 = nil
    local Parent = a1.Parent

    while Parent ~= nil do
        if Parent == a2 or not Parent:IsA("GuiObject") then
            break
        end

        v1 = Parent
        Y_3 = v1.AbsolutePosition.Y
        v2 = Y_3 + v1.AbsoluteSize.Y

        if Y_3 < Y - Y_2 or v3 + Y_2 < v2 then
            break
        end

        v4 = v1
        Parent = v1.Parent
    end

    return v4
end

local function getFocusRowContainer(a1, a2, a3)
    -- Line: 84
    -- upvalues: getSelectionGroupRowContainer (val), getRowBandContainer (val)
    -- types: a1: userdata, a2: userdata?, a3: userdata
    if a2 ~= nil and a1:IsDescendantOf(a2) then
        return a2
    end

    if a1:FindFirstAncestorWhichIsA("ScrollingFrame") ~= nil then
        return (getSelectionGroupRowContainer(a1))
    end

    return (getRowBandContainer(a1, a3))
end

local function hasSelectableToTheRight(a1, a2) -- Line: 97; types: a1: userdata, a2: userdata
    local X_2, Y_2, v1, v2
    local X = a1.AbsolutePosition.X
    local Y = a1.AbsolutePosition.Y
    local v3 = Y + a1.AbsoluteSize.Y

    for i, j in a2:GetDescendants() do
        if j ~= a1 and j:IsA("GuiObject") and j.Selectable and j.Visible then
            X_2 = j.AbsolutePosition.X
            Y_2 = j.AbsolutePosition.Y
            v1 = Y_2 + j.AbsoluteSize.Y
            v2 = false

            if Y < v1 then
                v2 = Y_2 < v3
            end

            if v2 and X + 2 < X_2 then
                return true
            end
        end
    end

    return false
end

return function(a1)
    -- Line: 125
    -- upvalues: SplitPaneStore (val), SignalsReact (val), useRegistryEntry (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), React (val), GuiService (val)
    -- upvalues: getSelectionGroupRowContainer (val), getRowBandContainer (val), hasSelectableToTheRight (val)
    local u3 = SplitPaneStore.getStore()
    local u7 = SignalsReact.useSignalState(u3.getSupportPaneEntryTarget)
    local u11 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.HeaderView)
    local u15 = React.useRef(nil)
    local v1 = {u11, u7, a1}

    React.useEffect(
        function()
            -- Line: 134
            -- upvalues: u15 (val), u3 (val), a1 (val), GuiService (upval), u7 (val), u11 (val)
            -- upvalues: getSelectionGroupRowContainer (upval), getRowBandContainer (upval)
            -- upvalues: hasSelectableToTheRight (upval)
            local function clearOverride() -- Line: 135; upvalues: u15 (upval)
                local current = u15.current

                if current ~= nil then
                    if current.object.NextSelectionRight == current.target then
                        current.object.NextSelectionRight = nil
                    end

                    u15.current = nil
                end
            end

            local function onSelectedCoreObjectChanged()
                -- Line: 146
                -- upvalues: u3 (upval), a1 (upval), GuiService (upval), u7 (upval), u15 (upval), u11 (upval)
                -- upvalues: getSelectionGroupRowContainer (upval), getRowBandContainer (upval)
                -- upvalues: hasSelectableToTheRight (upval)
                local v1 = u3.getIsSplitEnabled(false)
                local current = a1.current
                local SelectedCoreObject = GuiService.SelectedCoreObject

                if v1
                    and SelectedCoreObject ~= nil
                    and current ~= nil
                    and u7 ~= nil
                    and SelectedCoreObject:IsDescendantOf(current) then
                    local v2 = u11
                    local v3 = if v2 == nil then
                        if SelectedCoreObject:FindFirstAncestorWhichIsA("ScrollingFrame") == nil then
                            getRowBandContainer(SelectedCoreObject, current)
                        else
                            getSelectionGroupRowContainer(SelectedCoreObject)
                    else
                        if not SelectedCoreObject:IsDescendantOf(v2) then
                            if SelectedCoreObject:FindFirstAncestorWhichIsA("ScrollingFrame") == nil then
                                getRowBandContainer(SelectedCoreObject, current)
                            else
                                getSelectionGroupRowContainer(SelectedCoreObject)
                        else
                            v2
                    v2 = false

                    if v3 ~= nil then
                        v2 = not hasSelectableToTheRight(SelectedCoreObject, v3)
                    end

                    if not v2 then
                        local current_4 = u15.current

                        if current_4 ~= nil then
                            if current_4.object.NextSelectionRight == current_4.target then
                                current_4.object.NextSelectionRight = nil
                            end

                            u15.current = nil
                        end

                        return
                    end

                    local current_2 = u15.current

                    if current_2 ~= nil and current_2.object ~= SelectedCoreObject then
                        local current_3 = u15.current

                        if current_3 ~= nil then
                            if current_3.object.NextSelectionRight == current_3.target then
                                current_3.object.NextSelectionRight = nil
                            end

                            u15.current = nil
                        end
                    end

                    if SelectedCoreObject.NextSelectionRight ~= nil then
                        return
                    end

                    SelectedCoreObject.NextSelectionRight = u7
                    u15.current = {object = SelectedCoreObject, target = u7}

                    return
                end

                local current_5 = u15.current

                if current_5 ~= nil then
                    if current_5.object.NextSelectionRight == current_5.target then
                        current_5.object.NextSelectionRight = nil
                    end

                    u15.current = nil
                end
            end

            onSelectedCoreObjectChanged()

            local u12 = (GuiService:GetPropertyChangedSignal("SelectedCoreObject")):Connect(onSelectedCoreObjectChanged)

            return function() -- Line: 187; upvalues: u12 (val), u15 (upval)
                u12:Disconnect()

                local current = u15.current

                if current ~= nil then
                    if current.object.NextSelectionRight == current.target then
                        current.object.NextSelectionRight = nil
                    end

                    u15.current = nil
                end
            end
        end,
        v1
    )
end