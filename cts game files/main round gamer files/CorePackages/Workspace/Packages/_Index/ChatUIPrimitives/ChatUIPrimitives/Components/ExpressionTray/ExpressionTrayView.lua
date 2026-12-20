-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ExpressionTray.ExpressionTrayView
-- Decompile time: 9.93 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ExpressionEntryButtonView = require(script.Parent.ExpressionEntryButtonView)
local ExpressionFlyOutView = require(script.Parent.ExpressionFlyOutView)
local ExpressionTrayFocusRoot = require(script.Parent.ExpressionTrayFocusRoot)
local ExpressionTabBar = require(script.Parent.ExpressionTabBar)
local ExpressionSheetView = require(script.Parent.ExpressionSheetView)
local ExpressionPillView = require(script.Parent.ExpressionPillView)
local expressionKey = require(script.Parent.expressionKey).expressionKey

require(ChatUIPrimitives.UniversalMessage.Types)
require(ChatUIPrimitives.Hooks.useLayoutMode)

local getDefaultCooldownKey = require(ChatUIPrimitives.getDefaultCooldownKey)
local createNextOrder = (require(Parent.ReactUtils)).createNextOrder

local function expressionText(a1) -- Line: 56
    if a1.kind == "plain-text" then
        return a1.text
    end

    if a1.kind == "preset" then
        return a1.text or ""
    end

    if a1.kind == "emoji" then
        return a1.unicode or a1.name or a1.altText or ""
    end

    return a1.altText or ""
end

local function buildEntryButton(a1, a2)
    -- Line: 67
    -- upvalues: React (val), ExpressionEntryButtonView (val), Foundation (val)
    -- types: a1: table
    return React.createElement(
        ExpressionEntryButtonView,
        {
            onActivated = a1.onEntryActivated,
            isActive = a1.isOpen,
            size = Foundation.Enums.InputSize.Medium,
            buttonRef = a2,
        }
    )
end

local function buildContent(a1, a2)
    -- Line: 76
    -- upvalues: createNextOrder (val), getDefaultCooldownKey (val), expressionKey (val), React (val)
    -- upvalues: ExpressionPillView (val), Foundation (val), ExpressionTabBar (val)
    -- types: a1: table
    local name_2, v1, v2, v3, v4
    local v5 = nil

    for i, j in a1.categoryGroups do
        if j.categoryGroupId == a1.activeGroupId then
            v5 = j
            break
        end
    end

    local v6 = {}
    local categoryGroups_2 = a1.categoryGroups
    local v7 = nil
    local v8 = nil
    local v9, v10 = a1, a2

    for k, n in categoryGroups_2, v7, v8 do
        v1 = {id = n.categoryGroupId}
        name_2 = n.name or n.categoryGroupId
        v1.text = name_2

        table.insert(v6, v1)
    end

    local v11 = createNextOrder()
    v7 = {}
    v8 = false

    if v5 then
        local Text, View, content, createElement, createElement_2, name, v12, v13, v14, v15, v16, v17, v18, v19
        v4 = nil
        local v20 = nil

        for m, i5 in v5.categories, v4, v20 do
            v2 = {}
            v13 = nil
            v3 = nil

            for i6, i7 in i5.items, v13, v3 do
                content = i7.content
                v16 = getDefaultCooldownKey(content)
                v17 = if v16 == nil then
                    nil
                else
                    if v9.cooldownEndsAtByKey == nil then nil else v9.cooldownEndsAtByKey[v16]
                v18 = false

                if v10 ~= nil then
                    v18 = not v8
                end

                if v18 then
                    v8 = true
                end

                v19 = expressionKey(content)
                v2[v19] = (React.createElement(
                    ExpressionPillView,
                    {
                        text = if content.kind ~= "plain-text" then
                            if content.kind ~= "preset" then
                                if content.kind ~= "emoji" then
                                    content.altText or ""
                                else
                                    content.unicode or content.name or content.altText or ""
                            else
                                content.text or ""
                        else
                            content.text,
                        content = content,
                        layoutOrder = i6,
                        cooldownDurationSeconds = v9.cooldownDurationSeconds,
                        cooldownEndsAt = v17,
                        onActivated = v9.onExpressionActivated,
                        buttonRef = if not v18 then nil else v10,
                    }
                ))
            end

            v12 = createNextOrder()
            v13 = "Category_" .. i5.categoryId
            createElement = React.createElement
            View = Foundation.View
            v14 = {tag = "col gap-small size-full-0 auto-y", LayoutOrder = v11()}
            v15 = {}
            createElement_2 = React.createElement
            Text = Foundation.Text
            v18 = {
                tag = "size-full-0 auto-y text-label-medium text-align-x-left content-default",
                LayoutOrder = v12(),
            }
            name = i5.name or i5.categoryId
            v18.Text = name
            v15.Header = createElement_2(Text, v18)
            v15.Messages = React.createElement(
                Foundation.View,
                {
                    tag = "size-full-0 auto-y",
                    LayoutOrder = v12(),
                    layout = {
                        Wraps = true,
                        FillDirection = Enum.FillDirection.Horizontal,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 8),
                    },
                },
                v2
            )
            v7[v13] = (createElement(View, v14, v15))
        end
    end

    local footerText = if not v5 then
        v9.footerText
    else
        if not v5.footerText then v9.footerText else v5.footerText

    if footerText then
        v7.Footer = React.createElement(
            Foundation.Text,
            {
                TextWrapped = true,
                tag = "size-full-0 auto-y text-body-small text-align-x-left content-muted",
                LayoutOrder = v11(),
                Text = footerText,
                selection = if v9.focusNavEnabled ~= true then nil else {Selectable = true},
            }
        )
    end

    v4 = createNextOrder()
    local createElement_6 = React.createElement
    local View_3 = Foundation.View
    v2 = {}
    local createElement_7 = React.createElement
    v3 = {
        LayoutOrder = v4(),
        tabs = v6,
        activeTabId = v9.activeGroupId,
        onTabActivated = v9.onGroupActivated,
        onKeyboardActivated = v9.onKeyboardActivated,
    }
    local canLocalUserChat = false

    if v9.layoutMode == "Tray" then
        canLocalUserChat = v9.canLocalUserChat
    end

    v3.showKeyboardButton = canLocalUserChat
    v3.focusNavEnabled = v9.focusNavEnabled == true
    v2.Header = createElement_7(ExpressionTabBar, v3)
    v2.Divider = React.createElement(
        Foundation.Divider,
        {LayoutOrder = v4()}
    )
    v2.Scroll = React.createElement(
        Foundation.ScrollView,
        {
            tag = "grow size-full-0",
            LayoutOrder = v4(),
            scroll = {
                scrollBarVisibility = Foundation.Enums.ScrollBarVisibility.Always,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.fromScale(0, 0),
            },
            selection = if not v9.focusNavEnabled then nil else {Selectable = false},
        },
        {
            Categories = React.createElement(
                Foundation.View,
                {tag = "col gap-large size-full-0 auto-y padding-large"},
                v7
            ),
        }
    )

    return createElement_6(
        View_3,
        {tag = "col size-full"},
        v2
    )
end

local function buildFlyOut(a1, a2)
    -- Line: 192
    -- upvalues: React (val), ExpressionFlyOutView (val), ExpressionEntryButtonView (val), Foundation (val)
    -- upvalues: buildContent (val)
    -- types: a1: table
    return React.createElement(
        ExpressionFlyOutView,
        {
            isOpen = a1.isOpen,
            focusNavEnabled = a1.focusNavEnabled,
            onPressedOutside = a1.onPressedOutside,
            anchorContent = React.createElement(
                ExpressionEntryButtonView,
                {
                    onActivated = a1.onEntryActivated,
                    isActive = a1.isOpen,
                    size = Foundation.Enums.InputSize.Medium,
                    buttonRef = if not a2 then nil else a2.entryButtonRef,
                }
            ),
            content = buildContent(a1, if not a2 then nil else a2.defaultFocusRef),
            contentRef = if not a2 then nil else a2.containerRef,
        }
    )
end

return React.memo(function(a1)
    -- Line: 203
    -- upvalues: buildEntryButton (val), React (val), ExpressionSheetView (val), buildContent (val)
    -- upvalues: ExpressionTrayFocusRoot (val), buildFlyOut (val)
    -- types: a1: table
    if not a1.isVisible then
        return nil
    end

    local v1 = a1.layoutMode or "FlyOut"
    local v2 = a1.variant or "entry"

    if v2 == "overlay" and v1 ~= "Tray" then
        return nil
    end

    if v2 == "entry" and v1 == "Tray" then
        return buildEntryButton(a1, nil)
    end

    if v2 == "overlay" then
        return React.createElement(
            ExpressionSheetView,
            {
                isOpen = a1.isOpen,
                onPressedOutside = a1.onPressedOutside,
                content = buildContent(a1, nil),
            }
        )
    end

    if a1.focusNavEnabled == true then
        return React.createElement(
            ExpressionTrayFocusRoot,
            {
                isOpen = a1.isOpen,
                render = function(a1_2) -- Line: 230; upvalues: buildFlyOut (upval), a1 (val)
                    return buildFlyOut(a1, a1_2)
                end,
            }
        )
    end

    return buildFlyOut(a1, nil)
end)