-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.FailedStatePage
-- Decompile time: 2.17 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local Images = require(Parent.App.ImageSet.Images)
local EmptyState = require(Parent.App.Indicator.EmptyState)
local Button = require(Parent.App.Button.Button)
local ButtonType = require(Parent.App.Button.Enum.ButtonType)
local RenderOnFailedStyle = require(Parent.App.Loading.Enum.RenderOnFailedStyle)
local v1 = Roact.PureComponent:extend("FailedStatePage")
v1.validateProps = t.strictInterface({
    onRetry = t.optional(t.callback),
    renderOnFailed = t.optional(RenderOnFailedStyle.isEnumValue),
    text = t.optional(t.string),
})
v1.defaultProps = {renderOnFailed = RenderOnFailedStyle.RetryButton}

function v1.render(a1)
    -- Line: 36
    -- upvalues: RenderOnFailedStyle (val), Roact (val), EmptyState (val), Images (val), Button (val), ButtonType (val)
    if a1.props.renderOnFailed == RenderOnFailedStyle.EmptyStatePage then
        return Roact.createElement(
            EmptyState,
            {
                position = UDim2.fromScale(0.5, 0.5),
                anchorPoint = Vector2.new(0.5, 0.5),
                onActivated = a1.props.onRetry,
                icon = Images["icons/status/noconnection_large"],
                text = a1.props.text,
            }
        )
    end

    if a1.props.renderOnFailed ~= RenderOnFailedStyle.RetryButton then
        error("Failed to provide proper RenderOnFailedStyle")
        return
    end

    if a1.props.onRetry then
        return Roact.createElement(
            Button,
            {
                buttonType = ButtonType.Secondary,
                size = UDim2.fromOffset(44, 44),
                position = UDim2.fromScale(0.5, 0.5),
                anchorPoint = Vector2.new(0.5, 0.5),
                onActivated = a1.props.onRetry,
                icon = Images["icons/common/refresh"],
            }
        )
    end

    error("OnRetry callback empty. OnRetry needs to be a function to render the RetryButton")
end

return v1