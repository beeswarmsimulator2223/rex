-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.ui.SduiFeatureEntryPointUi
-- Decompile time: 3.31 ms

local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local React = require(Parent.React)
local Loading = (require(Parent.Foundation)).Loading
local SduiFeatureErrorUi = require(SduiSharedUtilities.ui.SduiFeatureErrorUi)

require(SduiSharedUtilities.SduiIntegrationTypes)

local FFlagSduiFeatureEntryPointTakesAbsoluteSizeHandler = (require(Parent.SharedFlags)).FFlagSduiFeatureEntryPointTakesAbsoluteSizeHandler

return React.forwardRef(function(a1, a2)
    -- Line: 33
    -- upvalues: React (val), FFlagSduiFeatureEntryPointTakesAbsoluteSizeHandler (val), Loading (val)
    -- upvalues: SduiFeatureErrorUi (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {}
    local Size = if not a1.Size then UDim2.new(1, 0, 0, 0) else a1.Size
    v1.Size = Size
    v1.AutomaticSize = if not a1.AutomaticSize then
        Enum.AutomaticSize.Y
    else
        a1.AutomaticSize
    v1.Position = a1.Position
    v1.LayoutOrder = a1.LayoutOrder
    v1.BorderSizePixel = 0
    v1.BackgroundTransparency = 1
    local AbsoluteSize = React.Change.AbsoluteSize
    v1[AbsoluteSize] = if not FFlagSduiFeatureEntryPointTakesAbsoluteSizeHandler then
        nil
    else
        a1.onAbsoluteSizeChange
    v1.ref = a2

    return createElement(
        "Frame",
        v1,
        {
            Content = if a1.uiStatus ~= "Loading" or not a1.shouldDisplayLoading then
                if a1.uiStatus ~= "Error" or not a1.shouldDisplayError then
                    if a1.uiStatus ~= "Resolved" then nil else a1.contentSlot
                else
                    if not a1.errorSlot then
                        React.createElement(
                            SduiFeatureErrorUi,
                            {onRetry = a1.onRetry}
                        )
                    else
                        a1.errorSlot
            else
                if not a1.loadingSlot then
                    React.createElement(
                        Loading,
                        {
                            testId = "sdui-feature-entry-point-loading",
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                        }
                    )
                else
                    a1.loadingSlot,
        }
    )
end)