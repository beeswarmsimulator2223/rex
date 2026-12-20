-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.UnfilteredThreads.CreateUnfilteredChatCell
-- Decompile time: 2.96 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatDetailsTelemetryEvents = require(AppChat.Components.ChatDetails.ChatDetailsTelemetryEvents)
local ChatDetailsTelemetryLayer = require(AppChat.Telemetry.Layers.ChatDetailsTelemetryLayer)
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local FlexIconWithTextCell = require(AppChat.Components.Cells.FlexIconWithTextCell)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local u54 = {bodyText = "Placeholder body", subTitleText = "Placeholder subtitle", cellHeight = 48}

function u54.onActivated() -- Line: 39
end

return function(a1)
    -- Line: 44
    -- upvalues: Cryo (val), u54 (val), useStyle (val), useTokens (val), useIsInExperience (val), useTelemetry (val)
    -- upvalues: ChatDetailsTelemetryLayer (val), useEffectOnMount (val), ChatDetailsTelemetryEvents (val), React (val)
    -- upvalues: FlexIconWithTextCell (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.join(u54, a1)
    local v2 = useStyle()
    local v3 = v1.style or v2
    local v4 = useTokens()
    local v5 = useIsInExperience()
    local u18 = useTelemetry(ChatDetailsTelemetryLayer.Context)

    useEffectOnMount(function() -- Line: 52; upvalues: u18 (val), ChatDetailsTelemetryEvents (upval)
        u18.emit(
            ChatDetailsTelemetryEvents.ChatDetailsCreateUnfilteredChatCellRendered,
            {}
        )
    end)

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = v1.layoutOrder,
            Size = UDim2.fromScale(1, 0),
        },
        {
            CreateUnfilteredChatRow = React.createElement(
                FlexIconWithTextCell,
                {
                    showDivider = false,
                    LayoutOrder = v1.layoutOrder,
                    onActivated = v1.onActivated,
                    primaryIcon = v1.iconImage,
                    Size = UDim2.new(1, 0, 0, v1.cellHeight),
                    style = v3,
                    Text = v1.bodyText,
                    SubTitleText = v1.subTitleText,
                    isDisabled = v1.isLoading,
                    BackgroundTransparency = if not v5 then nil else v4.Color.None.Transparency,
                }
            ),
        }
    )
end