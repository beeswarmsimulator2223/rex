-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.SplitPaneEducationalTourCollapsedControl
-- Decompile time: 4.32 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Divider = Foundation.Divider
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local Orientation = Foundation.Enums.Orientation
local useTokens = Foundation.Hooks.useTokens
local isSplitPaneEducationalTourGuiObjectVisible = require(script.Parent.isSplitPaneEducationalTourGuiObjectVisible)
local useTrackedRect = require(script.Parent.useTrackedRect)
local getSplitPaneEducationalTourStore = require(script.Parent.Parent.Stores.getSplitPaneEducationalTourStore)

local function isVisibleAndLaidOut(a1)
    -- Line: 21
    -- upvalues: isSplitPaneEducationalTourGuiObjectVisible (val)
    -- types: a1: userdata
    if not isSplitPaneEducationalTourGuiObjectVisible(a1) then
        return false
    end

    local Parent = a1.Parent
    local v1 = false

    if Parent ~= nil then
        v1 = Parent:IsA("GuiObject")

        if v1 then
            v1 = false

            if 0 < Parent.AbsoluteSize.X then
                v1 = 0 < Parent.AbsoluteSize.Y
            end
        end
    end

    return v1
end

return function()
    -- Line: 29
    -- upvalues: React (val), useTrackedRect (val), getSplitPaneEducationalTourStore (val)
    -- upvalues: isSplitPaneEducationalTourGuiObjectVisible (val), useTokens (val), View (val), Divider (val)
    -- upvalues: Orientation (val), Icon (val), IconName (val)
    local u3, v1 = React.useState(nil)
    local u7 = useTrackedRect(u3)
    local u10 = getSplitPaneEducationalTourStore(false)
    local v2 = {u3, u10}

    React.useLayoutEffect(
        function() -- Line: 34; upvalues: u3 (val), u10 (val)
            if u3 == nil then
                return
            end

            return function() -- Line: 39; upvalues: u10 (upval), u3 (upval)
                if (u10.getCollapsedExpandButtonInstance(false)) == u3 then
                    u10.setCollapsedExpandButtonRect(nil)
                    u10.setCollapsedExpandButtonInstance(nil)
                end
            end
        end,
        v2
    )

    v2 = {u3, u7, u10}
    React.useLayoutEffect(
        function()
            -- Line: 47
            -- upvalues: u3 (val), isSplitPaneEducationalTourGuiObjectVisible (upval), u7 (val), u10 (val)
            local v1

            if u3 == nil then
                return
            end

            if isSplitPaneEducationalTourGuiObjectVisible(u3) then
                local Parent = u3.Parent
                v1 = false

                if Parent ~= nil then
                    v1 = Parent:IsA("GuiObject")

                    if v1 then
                        v1 = false

                        if 0 < Parent.AbsoluteSize.X then
                            v1 = 0 < Parent.AbsoluteSize.Y
                        end
                    end
                end
            else
                v1 = false
            end

            if v1 and u7 ~= nil then
                u10.setCollapsedExpandButtonInstance(u3)
                u10.setCollapsedExpandButtonRect(u7)

                return
            end

            if (u10.getCollapsedExpandButtonInstance(false)) == u3 then
                u10.setCollapsedExpandButtonRect(nil)
            end
        end,
        v2
    )

    local v3 = useTokens()
    local ActionUtility = v3.Color.ActionUtility

    return React.createElement(
        View,
        {tag = "row align-y-center size-0-full auto-x padding-left-xsmall"},
        {
            DividerContainer = React.createElement(
                View,
                {tag = "size-0-600 auto-x", LayoutOrder = 1},
                {
                    Divider = React.createElement(
                        Divider,
                        {orientation = Orientation.Vertical}
                    ),
                }
            ),
            ButtonSlot = React.createElement(
                View,
                {tag = "size-1000-1000 padding-left-xsmall", LayoutOrder = 2},
                {
                    Button = React.createElement(
                        View,
                        {
                            tag = "row align-x-center align-y-center",
                            testId = "split-pane-educational-tour--expand",
                            ref = v1,
                            Size = UDim2.fromOffset(v3.Size.Size_1000, v3.Size.Size_1000),
                            padding = UDim.new(0, v3.Size.Size_250),
                            cornerRadius = UDim.new(0, v3.Radius.Medium),
                            backgroundStyle = ActionUtility.Background,
                            stroke = if ActionUtility.Border == nil then
                                nil
                            else
                                {
                                    Color = ActionUtility.Border.Color3,
                                    Transparency = ActionUtility.Border.Transparency,
                                },
                        },
                        {
                            Icon = React.createElement(
                                Icon,
                                {
                                    LayoutOrder = 1,
                                    name = IconName.RectangleRightPaneChevronLeft,
                                    size = v3.Size.Size_600,
                                    style = ActionUtility.Foreground,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end