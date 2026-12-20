-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.PromptsSystemBanner
-- Decompile time: 2.06 ms

local ServerTriggeredModals = script:FindFirstAncestor("ServerTriggeredModals")
local Parent = ServerTriggeredModals.Parent
local React = require(Parent.React)
local SduiFeatureEntryPoint = (require(Parent.SduiSharedUtilities)).SduiFeatureEntryPoint
local PromptStyle = require(script.Parent.SduiV2.PromptStyle)
local usePromptEntries = require(script.Parent.SduiV2.usePromptEntries)
local FFlagPromptsActionEventLogging = require(ServerTriggeredModals.Flags.FFlagPromptsActionEventLogging)

return function(a1)
    -- Line: 18
    -- upvalues: usePromptEntries (val), PromptStyle (val), React (val), SduiFeatureEntryPoint (val)
    -- upvalues: FFlagPromptsActionEventLogging (val)
    -- types: a1: table
    local v1 = usePromptEntries(a1.configKey, PromptStyle.SystemBanner)[1]

    if not v1 then
        return a1.contentSlot
    end

    local createElement = React.createElement
    local v2 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
    local v3 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v4 = {
        shouldDisplayLoading = false,
        shouldDisplayError = false,
        LayoutOrder = 1,
        configKey = a1.configKey,
        identifier = v1.identifier,
        appPage = a1.appPage,
    }
    v4.additionalAnalyticsData = if not FFlagPromptsActionEventLogging then
        nil
    else
        {promptInstanceId = if not v1.identifier then nil else v1.identifier}
    v3.SystemBanner = createElement_3(SduiFeatureEntryPoint, v4)
    v3.ContentContainer = React.createElement(
        "Frame",
        {LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0)},
        {
            UIFlexItem = React.createElement(
                "UIFlexItem",
                {FlexMode = Enum.UIFlexMode.Fill}
            ),
            Content = a1.contentSlot,
        }
    )

    return createElement("Frame", v2, v3)
end