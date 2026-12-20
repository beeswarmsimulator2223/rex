-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.withGuiObjectProps
-- Decompile time: 3.44 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local ReactIs = require(Parent.ReactIs)

require(Foundation.Components.Types)

local getTestIdTag = require(Foundation.Utility.getTestIdTag)
local indexBindable = require(Foundation.Utility.indexBindable)
local withCommonProps = require(Foundation.Utility.withCommonProps)

return function(a1, a2)
    -- Line: 45
    -- upvalues: indexBindable (val), ReactIs (val), withCommonProps (val), React (val), getTestIdTag (val)
    if type(a2) == "table" then
        a2.AutoLocalize = a1.AutoLocalize
        a2.AutomaticSize = a1.AutomaticSize
        a2.BackgroundColor3 = if not a1.backgroundStyle then
            nil
        else
            indexBindable(a1.backgroundStyle, "Color3")
        a2.BackgroundTransparency = if not a1.backgroundStyle then
            nil
        else
            indexBindable(a1.backgroundStyle, "Transparency")
        a2.BorderSizePixel = a1.BorderSizePixel
        a2.BorderColor3 = a1.BorderColor3
        a2.BorderMode = a1.BorderMode
        a2.ClipsDescendants = a1.ClipsDescendants
        a2.Rotation = a1.Rotation
        a2.SizeConstraint = a1.SizeConstraint

        if a1.selection then
            a2.Selectable = a1.selection.Selectable
            a2.SelectionImageObject = a1.selection.SelectionImageObject
            a2.SelectionOrder = a1.selection.SelectionOrder
            a2.NextSelectionDown = a1.selection.NextSelectionDown
            a2.NextSelectionLeft = a1.selection.NextSelectionLeft
            a2.NextSelectionRight = a1.selection.NextSelectionRight
            a2.NextSelectionUp = a1.selection.NextSelectionUp
        end

        if a1.selectionGroup ~= nil then
            if type(a1.selectionGroup) == "boolean" then
                a2.SelectionGroup = a1.selectionGroup
            elseif not ReactIs.isBinding(a1.selectionGroup) then
                local selectionGroup_2 = a1.selectionGroup
                a2.SelectionGroup = true
                a2.SelectionBehaviorUp = selectionGroup_2.SelectionBehaviorUp
                a2.SelectionBehaviorDown = selectionGroup_2.SelectionBehaviorDown
                a2.SelectionBehaviorLeft = selectionGroup_2.SelectionBehaviorLeft
                a2.SelectionBehaviorRight = selectionGroup_2.SelectionBehaviorRight
            else
                a2.SelectionGroup = a1.selectionGroup
            end
        end

        a2.Size = a1.Size
    end

    local v1 = withCommonProps(a1, a2)
    v1[React.Change.AbsoluteSize] = a1.onAbsoluteSizeChanged
    v1.onAbsoluteSizeChanged = nil
    v1[React.Change.AbsolutePosition] = a1.onAbsolutePositionChanged
    v1.onAbsolutePositionChanged = nil
    local v2 = getTestIdTag(v1.testId)

    if not v1[React.Tag] or not v2 then
        v1[React.Tag] = v1[React.Tag] or v2
    else
        local Tag = React.Tag
        v1[Tag] = v1[Tag] .. " " .. v2
    end

    v1.testId = nil

    return v1
end