-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.DetailsPage.DetailsPageBody
-- Decompile time: 11.16 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local ContentPosition = require(script.Parent.ContentPosition)
local validateDetailsPageComponentList = require(script.Parent.validateDetailsPageComponentList)
local getPlatformConfig = require(script.Parent.getPlatformConfig)
local DetailsPageTitleContent = require(script.Parent.DetailsPageTitleContent)
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local v1 = Roact.PureComponent:extend("DetailsPageBody")
v1.validateProps = t.strictInterface({
    titleText = t.optional(t.string),
    subTitleText = t.optional(t.string),
    renderInfoContent = t.optional(t.callback),
    componentList = t.optional(validateDetailsPageComponentList),
    dualPanelBreakpoint = t.optional(t.number),
    sideMargin = t.optional(t.number),
    bodyClipsDescendants = t.optional(t.boolean),
    maxContentWidth = t.optional(t.number),
    showPageDetails = t.optional(t.boolean),
    deviceType = t.optional(t.string),
    bottomPadding = t.optional(t.number),
})
v1.defaultProps = {bodyClipsDescendants = true, showPageDetails = false}

function v1.init(a1) -- Line: 48; upvalues: Roact (val)
    a1.state = {}
    a1.containerFrameRef = Roact.createRef()
    a1.mounted = false

    function a1.onContainerSizeChange(a1_2) -- Line: 54; upvalues: a1 (val)
        if not a1.mounted then
            return
        end

        a1:setState(function(a1, a2) -- Line: 59; upvalues: a1_2 (val)
            if a1.containerWidth ~= a1_2.AbsoluteSize.x then
                return {containerWidth = a1_2.AbsoluteSize.x}
            end

            return nil
        end)
    end
end

function v1:renderSinglePanel() -- Line: 70; upvalues: Roact (val)
    local createElement_4, v1, v2, v3
    local v4 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 24),
            }
        ),
        UISizeConstraint = if not self.props.maxContentWidth then
            nil
        else
            Roact.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(self.props.maxContentWidth, (1 / 0))}
            ),
    }

    for k, v in pairs(self.props.componentList) do
        v3 = k .. "Container"
        createElement_4 = Roact.createElement
        v1 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = v.portraitLayoutOrder,
            ZIndex = v.portraitZIndex,
        }
        v2 = {}
        v2[k] = (v.renderComponent())
        v4[v3] = (createElement_4("Frame", v1, v2))
    end

    return {
        Panel = Roact.createElement(
            "Frame",
            {
                ClipsDescendants = false,
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.fromScale(0.5, 0),
                Size = UDim2.fromScale(1, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            },
            v4
        ),
    }
end

function v1:renderDualPanel() -- Line: 110; upvalues: Roact (val), ContentPosition (val)
    local createElement_6, v1, v2, v3, v4
    local v5 = if not (self.state.containerWidth < 1920) then 96 else 48
    local v6 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 24),
            }
        ),
    }
    local v7 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, 24),
            }
        ),
    }

    for k, v in pairs(self.props.componentList) do
        v4 = v6

        if v.landscapePosition == ContentPosition.Right then
            v4 = v7
        end

        v1 = k .. "Container"
        createElement_6 = Roact.createElement
        v2 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = v.landscapeLayoutOrder,
        }
        v3 = {}
        v3[k] = (v.renderComponent())
        v4[v1] = (createElement_6("Frame", v2, v3))
    end

    local v8 = Roact.createElement(
        "Frame",
        {
            ClipsDescendants = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(0.5, -v5 / 2, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        v6
    )
    local v9 = Roact.createElement(
        "Frame",
        {
            ClipsDescendants = false,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(0.5, -v5 / 2, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        v7
    )

    return {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Horizontal,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, v5),
            }
        ),
        LeftPanel = v8,
        RightPanel = v9,
    }
end

function v1:renderBodyContent() -- Line: 177
    local v1 = self.props.dualPanelBreakpoint or 1280

    if self.state.containerWidth and self.props.componentList then
        if self.state.containerWidth < v1 then
            return self:renderSinglePanel()
        end

        return self:renderDualPanel()
    end

    return {}
end

function v1.render(a1) -- Line: 190; upvalues: getPlatformConfig (val), Roact (val), DetailsPageTitleContent (val)
    local v1 = getPlatformConfig(a1.props.deviceType)
    local sideMargin = if not a1.props.sideMargin then
        v1.sideMargin
    else
        a1.props.sideMargin
    local createElement = Roact.createElement
    local v2 = {
        Size = UDim2.fromScale(1, 0),
        BackgroundTransparency = 1,
        ClipsDescendants = a1.props.bodyClipsDescendants,
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    v2[Roact.Ref] = a1.containerFrameRef
    v2[Roact.Change.AbsoluteSize] = a1.onContainerSizeChange
    local v3 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
            }
        ),
        UIPadding = Roact.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, sideMargin),
                PaddingRight = UDim.new(0, sideMargin),
            }
        ),
    }
    local showPageDetails = a1.props.showPageDetails
        and Roact.createElement(
            DetailsPageTitleContent,
            {
                layoutOrder = 1,
                titleText = a1.props.titleText,
                subTitleText = a1.props.subTitleText,
                renderInfoContent = a1.props.renderInfoContent,
                verticalAlignment = Enum.VerticalAlignment.Top,
            }
                or nil
        )
    v3.TitleInfo = showPageDetails
    v3.Padding = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, if a1.props.showPageDetails then sideMargin else 24),
        }
    )
    v3.ContentFrame = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
        },
        a1:renderBodyContent()
    )
    v3.BottomPadding = Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            LayoutOrder = 4,
            Size = UDim2.new(1, 0, 0, a1.props.bottomPadding or 3 * sideMargin),
        }
    )

    return createElement("Frame", v2, v3)
end

function v1.didMount(a1) -- Line: 240
    a1.mounted = true

    if a1.containerFrameRef.current then
        a1.onContainerSizeChange(a1.containerFrameRef.current)
    end
end

function v1.willUnmount(a1) -- Line: 248
    a1.mounted = false
end

return v1