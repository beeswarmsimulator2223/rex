-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.CTAButtonsRow
-- Decompile time: 7.85 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent

require(ProfilePlatform.Components.CTARow.Types)
require(ProfilePlatform.Common.Enums)

local React = require(Parent.React)
local CTAButton = require(ProfilePlatform.Components.CTARow.CTAButton)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Text = Foundation.Text
local PopoverAlign = Foundation.Enums.PopoverAlign
local useTokens = Foundation.Hooks.useTokens
local useDisabledReasonText = require(ProfilePlatform.Components.ProfileActionBar.useDisabledReasonText)
local FFlagEnableProfilePlatformDisabledReasonText = require(ProfilePlatform.Flags.FFlagEnableProfilePlatformDisabledReasonText)

return function(a1)
    -- Line: 26
    -- upvalues: FFlagEnableProfilePlatformDisabledReasonText (val), useTokens (val), React (val)
    -- upvalues: useDisabledReasonText (val), CTAButton (val), PopoverAlign (val), View (val), Text (val)
    -- types: a1: table
    local v1, v2
    local v3 = if not FFlagEnableProfilePlatformDisabledReasonText then nil else useTokens()

    if not FFlagEnableProfilePlatformDisabledReasonText then
        v1 = nil
    else
        local useMemo = React.useMemo
        v2 = {a1.buttonList}
        v1 = useMemo(
            function() -- Line: 30; upvalues: a1 (val)
                for i, j in a1.buttonList do
                    if j.disabledReason then
                        return j.disabledReason
                    end
                end

                return nil
            end,
            v2
        )
    end

    local v4 = if not FFlagEnableProfilePlatformDisabledReasonText then nil else useDisabledReasonText(v1)
    local useMemo_2 = React.useMemo
    local v5 = {a1.buttonList}
    v2 = useMemo_2(
        function() -- Line: 44; upvalues: a1 (val), React (upval), CTAButton (upval), PopoverAlign (upval)
            local Start, createElement, v1, v2
            local v3 = {}
            local v4 = nil
            local v5 = nil

            for i, j in a1.buttonList, v4, v5 do
                v1 = ("CTAButton_%*"):format(i)
                createElement = React.createElement
                v2 = {buttonItem = j, layoutOrder = i}
                Start = if not (i <= #a1.buttonList / 2) then
                    PopoverAlign.End
                else
                    PopoverAlign.Start
                v2.align = Start
                v3[v1] = (createElement(CTAButton, v2))
            end

            return v3
        end,
        v5
    )
    local createElement = React.createElement
    local v6 = {tag = "col gap-small size-full-0 auto-y", LayoutOrder = a1.layoutOrder}
    local v7 = {
        ButtonRow = React.createElement(
            View,
            {tag = "row gap-small size-full-0 auto-y", LayoutOrder = 0},
            v2
        ),
    }
    v7.DisabledReasonText = if not FFlagEnableProfilePlatformDisabledReasonText or not v4 or not v3 then
        nil
    else
        React.createElement(
            Text,
            {
                LayoutOrder = 1,
                TextWrapped = true,
                tag = "size-full-0 auto-y text-align-x-left text-align-y-bottom",
                Text = v4,
                fontStyle = v3.Typography.CaptionMedium,
                colorStyle = v3.Color.Content.Emphasis,
            }
        )

    return createElement(View, v6, v7)
end