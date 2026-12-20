-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Traversal.TeleportBackButton
-- Decompile time: 3.66 ms

local TeleportService = game:GetService("TeleportService")
local CoreScriptsRoactCommon = script:FindFirstAncestor("CoreScriptsRoactCommon")
local Parent = CoreScriptsRoactCommon.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local useTeleportBack = require(CoreScriptsRoactCommon.Hooks.useTeleportBack)
local TraversalTelemetry = require(script.Parent.TraversalTelemetry)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 23
        -- upvalues: TeleportService (val), useTeleportBack (val), Foundation (val), React (val), View (val)
        -- upvalues: TraversalTelemetry (val), Icon (val), IconName (val), IconSize (val), Text (val)
        -- types: a1: table
        local ThirdPartyTeleportInfo, ThirdPartyTeleportInfo_2 = TeleportService:GetThirdPartyTeleportInfo(false)
        local u10 = useTeleportBack(ThirdPartyTeleportInfo_2)
        local v1 = Foundation.Hooks.useTokens()
        local Foreground = v1.Color.ActionStandard.Foreground
        local createElement = React.createElement
        local v2 = {
            tag = "padding-left-small padding-right-medium align-x-center align-y-center auto-x bg-over-media-0 radius-circle row size-0-1100",
            onActivated = function() -- Line: 32; upvalues: TraversalTelemetry (upval), ThirdPartyTeleportInfo (val), u10 (val)
                TraversalTelemetry.sendBackButtonActionEvent({
                    integration_id = "back_button",
                    event_type = "click",
                    destination_universe_id = ThirdPartyTeleportInfo,
                })

                u10()
            end,
            ref = a2,
        }
        local v3 = {}
        local createElement_2 = React.createElement
        local v4 = {
            LayoutOrder = 1,
            name = IconName.ChevronLargeLeft,
            style = Foreground,
            size = IconSize.Medium,
        }
        v3.TeleportBackIcon = createElement_2(Icon, v4)
        local text = a1.text

        if text then
            local createElement_3 = React.createElement
            v4 = {
                tag = "auto-x size-0-full text-truncate-split text-label-medium",
                LayoutOrder = 2,
                Text = a1.text,
            }
            local textLimitWidth = a1.textLimitWidth
                and {
                    MaxSize = Vector2.new(a1.textLimitWidth, v1.Size.Size_1100),
                }
            v4.sizeConstraint = textLimitWidth
            v4.textStyle = Foreground
            text = createElement_3(Text, v4)
        end

        v3.TeleportText = text

        return createElement(View, v2, v3)
    end)
)