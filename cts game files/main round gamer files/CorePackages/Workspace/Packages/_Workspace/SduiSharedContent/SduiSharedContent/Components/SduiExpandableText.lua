-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.SduiExpandableText
-- Decompile time: 3.44 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local AppBlox = require(Parent.AppBlox)
local Foundation = require(Parent.Foundation)
local reportUnifiedLoggingAction = (require(Parent.SduiCoreSystem)).reportUnifiedLoggingAction
local ExpandableText = AppBlox.ExpandableText
local View = Foundation.View

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: React (val), reportUnifiedLoggingAction (val), View (val), ExpandableText (val)
    local layoutOrder = a1.layoutOrder
    local useCallback = React.useCallback
    local v1 = {a1.onExpandChanged, a1.analyticsContext, a1.sduiContext}
    local v2 = useCallback(
        function(a1_2) -- Line: 27; upvalues: a1 (val), reportUnifiedLoggingAction (upval); types: a1_2: boolean
            if a1.onExpandChanged then
                a1.onExpandChanged(a1_2)
            end

            reportUnifiedLoggingAction(
                a1.sduiContext,
                {actionType = "ExpandableTextToggle", actionParams = {isExpanded = a1_2}},
                a1.analyticsContext
            )
        end,
        v1
    )
    local v3 = {text = a1.text}
    v3.LayoutOrder = if not a1.headerComponent then
        layoutOrder
    else
        if not a1.text then layoutOrder else if a1.text == "" then layoutOrder else 2
    v3.compactNumberOfLines = a1.compactNumberOfLines
    v3.fontStyle = a1.fontStyle
    v3.textStyle = a1.textStyle
    v3.pressedTextStyle = a1.pressedTextStyle
    v3.expandedInitially = a1.expandedInitially
    v3.avoidBlankLineClip = a1.avoidBlankLineClip
    v3.onExpandChanged = v2
    v3.selectable = a1.selectable

    if a1.headerComponent and a1.text and a1.text ~= "" then
        return React.createElement(
            View,
            {tag = "size-full-0 auto-y col gap-large", LayoutOrder = layoutOrder},
            {
                Header = React.cloneElement(
                    a1.headerComponent,
                    {layoutOrder = 1}
                ),
                Content = React.createElement(ExpandableText, v3),
            }
        )
    end

    return React.createElement(ExpandableText, v3)
end)