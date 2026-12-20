-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.getSplitPaneEducationalTourPresentation
-- Decompile time: 6.73 ms

local Parent = (script:FindFirstAncestor("SplitPane")).Parent
require(Parent.React)

local function expandRect(a1, a2) -- Line: 38; types: a1: userdata, a2: number
    return Rect.new(a1.Min.X - a2, a1.Min.Y - a2, a1.Max.X + a2, a1.Max.Y + a2)
end

return function(a1) -- Line: 42; types: a1: table
    local X, collapsedExpandButtonRect, collapsedSpotlightPadding, gamepadCollapsedStepOne, isDirectionalInput,
        isSupportPaneCollapsed, v1, v2
    local dispatch = 0

    while true do
        if dispatch < 20 then
            if dispatch < 10 then
                if dispatch < 5 then
                    if dispatch < 2 then
                        if dispatch < 1 then
                            isSupportPaneCollapsed = false
                            dispatch = if a1.stepIndex ~= 1 then 2 else 1
                        else
                            isSupportPaneCollapsed = a1.isSupportPaneCollapsed
                            dispatch = 2
                        end
                    elseif dispatch < 3 then
                        isDirectionalInput = isSupportPaneCollapsed
                        dispatch = if not isDirectionalInput then 4 else 3
                    elseif dispatch < 4 then
                        isDirectionalInput = a1.isDirectionalInput
                        dispatch = 4
                    else
                        v1 = not isSupportPaneCollapsed
                        dispatch = if v1 then 10 else 5
                    end
                elseif dispatch < 7 then
                    if dispatch < 6 then
                        v1 = true
                        dispatch = if a1.anchors.gamepadCollapsedStepOne ~= nil then 10 else 6
                    else
                        v1 = false
                        dispatch = if a1.collapsedExpandButtonRect == nil then 10 else 7
                    end
                elseif dispatch < 8 then
                    dispatch = if a1.anchors.collapsedExpandButton ~= nil then 9 else 8
                else
                    v1 = not (dispatch < 9)
                    dispatch = 10
                end
            elseif dispatch < 15 then
                if dispatch < 12 then
                    dispatch = if dispatch < 11 then
                        if not isDirectionalInput then 13 else 11
                    else
                        if a1.anchors.gamepadCollapsedStepOne == nil then 13 else 12
                elseif dispatch < 13 then
                    gamepadCollapsedStepOne = a1.anchors.gamepadCollapsedStepOne
                    dispatch = 31
                else
                    dispatch = if dispatch < 14 then
                        if not isSupportPaneCollapsed then 16 else 14
                    else
                        if a1.anchors.collapsedExpandButton == nil then 16 else 15
                end
            elseif dispatch < 17 then
                if dispatch < 16 then
                    gamepadCollapsedStepOne = a1.anchors.collapsedExpandButton
                    dispatch = 31
                else
                    dispatch = if a1.stepIndex ~= 2 then 20 else 17
                end
            elseif dispatch < 18 then
                dispatch = if not a1.isDirectionalInput then 20 else 18
            elseif dispatch < 19 then
                dispatch = if a1.anchors.gamepadStepTwo == nil then 20 else 19
            else
                gamepadCollapsedStepOne = a1.anchors.gamepadStepTwo
                dispatch = 31
            end
        elseif dispatch < 30 then
            if dispatch < 25 then
                if dispatch < 22 then
                    dispatch = if dispatch < 21 then
                        if a1.stepIndex ~= 2 then 23 else 21
                    else
                        if a1.anchors.bottomPane == nil then 23 else 22
                elseif dispatch < 23 then
                    gamepadCollapsedStepOne = a1.anchors.bottomPane
                    dispatch = 31
                else
                    dispatch = if dispatch < 24 then
                        if a1.stepIndex ~= 3 then 27 else 24
                    else
                        if not a1.isDirectionalInput then 27 else 25
                end
            elseif dispatch < 27 then
                if dispatch < 26 then
                    dispatch = if a1.anchors.gamepadFinal == nil then 27 else 26
                else
                    gamepadCollapsedStepOne = a1.anchors.gamepadFinal
                    dispatch = 31
                end
            elseif dispatch < 28 then
                dispatch = if a1.stepIndex ~= 3 then 30 else 28
            elseif dispatch < 29 then
                dispatch = if a1.anchors.topRightControl == nil then 30 else 29
            else
                gamepadCollapsedStepOne = a1.anchors.topRightControl
                dispatch = 31
            end
        elseif dispatch < 35 then
            if dispatch < 32 then
                if dispatch < 31 then
                    gamepadCollapsedStepOne = a1.anchors.supportPane
                    dispatch = 31
                else
                    dispatch = if not isSupportPaneCollapsed then 35 else 32
                end
            elseif dispatch < 33 then
                dispatch = if isDirectionalInput then 35 else 33
            elseif dispatch < 34 then
                dispatch = if a1.collapsedExpandButtonRect == nil then 35 else 34
            else
                collapsedExpandButtonRect = a1.collapsedExpandButtonRect
                collapsedSpotlightPadding = a1.collapsedSpotlightPadding
                v2 = Rect.new(collapsedExpandButtonRect.Min.X - collapsedSpotlightPadding, collapsedExpandButtonRect.Min.Y - collapsedSpotlightPadding, collapsedExpandButtonRect.Max.X + collapsedSpotlightPadding, collapsedExpandButtonRect.Max.Y + collapsedSpotlightPadding)
                dispatch = 36
            end
        elseif dispatch < 38 then
            if dispatch < 36 then
                v2 = nil
                dispatch = 36
            else
                dispatch = if dispatch < 37 then
                    if isSupportPaneCollapsed then 39 else 37
                else
                    if a1.supportPaneRect == nil then 39 else 38
            end
        else
            if dispatch < 39 then
                X = a1.supportPaneRect.Min.X
            else
                if not (dispatch < 40) then
                    return {
                        isCollapsedStepOne = isSupportPaneCollapsed,
                        isGamepadCollapsedStepOne = isDirectionalInput,
                        isAnchorReady = v1,
                        anchorRef = gamepadCollapsedStepOne,
                        spotlightRect = v2,
                        dimEndX = X,
                    }
                end

                X = nil
            end

            dispatch = 40
        end
    end
end