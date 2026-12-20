-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Components.Selector
-- Decompile time: 9.18 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local Checkbox = Foundation.Checkbox
local Image = Foundation.Image
local ScaleType = Enum.ScaleType
local Text = Foundation.Text
local View = Foundation.View

require(GenericAbuseReporting.Bedui.Provider.AbuseReportBeduiTypes)

local AbuseVector = require(GenericAbuseReporting.Enums.AbuseVector)
local ComponentSubtext = require(GenericAbuseReporting.Bedui.Components.ComponentSubtext)
local getPlaceMediaAssetIds = require(GenericAbuseReporting.Bedui.Utils.getPlaceMediaAssetIds)
local useFormData = require(GenericAbuseReporting.Bedui.Provider.useFormData)
local u52 = UDim2.fromOffset(180, 101)
local u53 = {[AbuseVector.Place] = "THUMBNAIL_IDS"}

return React.memo(function(a1)
    -- Line: 38
    -- upvalues: React (val), useFormData (val), useRoactService (val), RoactNetworking (val), AbuseVector (val)
    -- upvalues: getPlaceMediaAssetIds (val), u53 (val), View (val), Checkbox (val), Image (val), ScaleType (val)
    -- upvalues: u52 (val), Text (val), ComponentSubtext (val)
    -- types: a1: table
    local u4, u5 = React.useState({})
    local u9, u10 = React.useState({})
    local custom = useFormData().custom
    local updateForm = useFormData().updateForm
    local updateAdditionalReportTags = useFormData().updateAdditionalReportTags
    local u22 = useRoactService(RoactNetworking)
    local u31 = React.useRef((("selector-%*"):format((DateTime.now()))))
    local useEffect = React.useEffect
    local v1 = {}
    local abuseVector = a1.abuseVector
    local v2 = getPlaceMediaAssetIds
    local universeId = custom and custom.universeId
    v1[1] = abuseVector
    v1[2] = v2
    v1[3] = u22
    v1[4] = universeId

    useEffect(
        function()
            -- Line: 52
            -- upvalues: a1 (val), AbuseVector (upval), getPlaceMediaAssetIds (upval), u22 (val), custom (val), u5 (val)
            if a1.abuseVector == AbuseVector.Place then
                (getPlaceMediaAssetIds(u22, (tostring(custom and custom.universeId)))):andThen(function(a1)
                    -- Line: 54
                    -- upvalues: u5 (upval)
                    u5(a1)
                end)
            end
        end,
        v1
    )

    local useCallback = React.useCallback
    v1 = {a1.component, a1.abuseVector, updateForm}
    local u61 = useCallback(
        function(a1_2)
            -- Line: 61
            -- upvalues: u10 (val), a1 (val), AbuseVector (upval), updateAdditionalReportTags (val), u31 (val)
            -- upvalues: u53 (upval)
            -- types: a1_2: string
            u10(function(a1_3)
                -- Line: 62
                -- upvalues: a1_2 (val), a1 (upval), AbuseVector (upval), updateAdditionalReportTags (upval)
                -- upvalues: u31 (upval), u53 (upval)
                local v1 = table.clone(a1_3)
                local v2 = table.find(v1, a1_2)

                if not v2 then
                    table.insert(v1, a1_2)
                else
                    table.remove(v1, v2)
                end

                if a1.abuseVector == AbuseVector.Place then
                    local v3 = table.concat(v1, ",")

                    if updateAdditionalReportTags then
                        updateAdditionalReportTags(
                            u31.current,
                            {tagKey = u53[a1.abuseVector], tagValue = v3}
                        )
                    end
                end

                return v1
            end)
        end,
        v1
    )
    local v3 = {u4, u9}
    local v4 = React.useMemo(
        function()
            -- Line: 85
            -- upvalues: u4 (val), React (upval), View (upval), Checkbox (upval), u9 (val), u61 (val), Image (upval)
            -- upvalues: ScaleType (upval), u52 (upval)
            local createElement, createElement_2, v1, v2
            local v3 = {}

            for i, v in ipairs(u4) do
                createElement = React.createElement
                v1 = {}
                createElement_2 = React.createElement
                v2 = {
                    label = "",
                    isChecked = table.find(u9, v) ~= nil,
                    onActivated = function() -- Line: 97; upvalues: u61 (upval), v (val)
                        u61(v)
                    end,
                }
                v1.Checkbox = createElement_2(Checkbox, v2)
                v1.Image = React.createElement(
                    Image,
                    {
                        Image = ("rbxthumb://type=Asset&id=%*&w=768&h=432"):format(v),
                        ScaleType = ScaleType.Fit,
                        Size = u52,
                        onActivated = function() -- Line: 105; upvalues: u61 (upval), v (val)
                            u61(v)
                        end,
                    }
                )

                table.insert(
                    v3,
                    (createElement(
                        View,
                        {
                            tag = "size-0-0 auto-xy row gap-small self-center border-radius-medium padding-small",
                            LayoutOrder = i,
                        },
                        v1
                    ))
                )
            end

            return v3
        end,
        v3
    )

    if #u4 ~= 0 then
        return (React.createElement(
            View,
            {tag = "size-full-0 auto-y col gap-small", LayoutOrder = a1.layoutOrder},
            {
                Prompt = React.createElement(
                    Text,
                    {
                        tag = "auto-xy",
                        LayoutOrder = 0,
                        Text = a1.component.selector.prompt,
                    }
                ),
                CheckboxGroup = React.createElement(
                    View,
                    {tag = "size-full-0 auto-y col", LayoutOrder = 1},
                    v4
                ),
                ComponentSubtext = React.createElement(
                    ComponentSubtext,
                    {
                        layoutOrder = 2,
                        isErrorState = a1.isErrorState,
                        isOptional = a1.component.isOptional,
                        requirementMessage = a1.component.requirementMessage,
                    }
                ),
            }
        ))
    end

    return nil
end)