-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.OnPlatformSurveys.OnPlatformSurveys.Components.SurveyModal
-- Decompile time: 4.58 ms

local OnPlatformSurveys = script:FindFirstAncestor("OnPlatformSurveys")
local Parent = OnPlatformSurveys.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local DialogSize = Foundation.Enums.DialogSize
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local useScaledValue = Foundation.Hooks.useScaledValue
local useSurveyFocusRefs = require(OnPlatformSurveys.Hooks.useSurveyFocusRefs)

return React.memo(function(a1)
    -- Line: 29
    -- upvalues: React (val), useScaledValue (val), useSurveyFocusRefs (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: Sheet (val), DialogSize (val), Text (val), View (val)
    -- types: a1: table
    local v1 = a1.isOpen ~= false
    local onClose = a1.onClose
    local v2, u10 = React.useState(0)
    local v3, u15 = React.useState(0)
    local v4 = React.useCallback(
        function(a1) -- Line: 35; upvalues: u10 (val); types: a1: userdata
            u10(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v5 = React.useCallback(
        function(a1) -- Line: 38; upvalues: u15 (val); types: a1: userdata
            u15(a1.AbsoluteSize.Y)
        end,
        {}
    )
    local v6 = useScaledValue(116)
    local v7 = (if not a1.children then 0 else v2) + v6
    local u42 = v7 + (if not a1.footer then 0 else v3)
    local v8 = {u42}
    v7 = React.useMemo(
        function() -- Line: 47; upvalues: u42 (val)
            return {u42}
        end,
        v8
    )
    local v9 = useSurveyFocusRefs(FocusNavigableSurfaceIdentifierEnum.CentralOverlay, onClose)
    local createElement = React.createElement
    local Root = Sheet.Root
    local v10 = {
        preferCenterSheet = true,
        isOpen = v1,
        onClose = onClose,
        size = DialogSize.Large,
        centerSheetHeight = u42,
        snapPoints = v7,
        ref = v9,
    }
    local v11 = {}
    local createElement_2 = React.createElement
    local Header = Sheet.Header
    local v12 = {}
    local v13 = a1.title
        and React.createElement(
            Text,
            {
                tag = "fill auto-y text-heading-small text-wrap text-align-x-left content-emphasis",
                Text = a1.title,
            }
        )
        or nil
    v12.Title = v13
    v11.Header = createElement_2(
        Header,
        {hasCloseAffordance = true},
        v12
    )
    v11.Content = React.createElement(
        Sheet.Content,
        {},
        {
            Body = React.createElement(
                View,
                {tag = "col size-full-0 auto-y padding-bottom-small", onAbsoluteSizeChanged = v4},
                a1.children
            ),
        }
    )
    local v14 = a1.footer
        and React.createElement(
            Sheet.Actions,
            {},
            {
                Footer = React.createElement(
                    View,
                    {tag = "row size-full-0 auto-y", onAbsoluteSizeChanged = v5},
                    a1.footer
                ),
            }
        )
        or nil
    v11.Actions = v14

    return createElement(Root, v10, v11)
end)