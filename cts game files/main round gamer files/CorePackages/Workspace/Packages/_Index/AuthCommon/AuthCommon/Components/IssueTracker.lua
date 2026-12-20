-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.IssueTracker
-- Decompile time: 18.67 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Roact = require(Parent.Roact)

require(Parent.React)

local RoactRodux = require(Parent.RoactRodux)
local RoactServices_3 = (require(Parent.RoactServices)).RoactServices
local RoactNetworking = (require(Parent.RoactServiceTags)).RoactNetworking
local t = require(Parent.t)
local tutils = require(Parent.tutils)
local ArgCheck = require(Parent.ArgCheck)
local UIBlox = require(Parent.UIBlox)
local withStyle = UIBlox.Style.withStyle
local withLocalization = require(Parent.Localization).withLocalization
local Foundation = require(Parent.Foundation)
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local IconVariant = Foundation.Enums.IconVariant
local FitChildren = require(AuthCommon.Components.FitChildren)
local FitTextLabel = require(AuthCommon.Components.FitTextLabel)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local Logger = require(AuthCommon.Components.Logger)
local IssueCondition = require(AuthCommon.Enums.IssueCondition)
local InputValidity = require(AuthCommon.Enums.InputValidity)
local u80 = Roact.createBinding(0)
local u86 = t.interface({
    validateFunction = t.callback,
    getIssueMessageList = t.callback,
    getDefaultIssues = t.callback,
})
local v1 = Roact.PureComponent:extend("IssueTracker")
local SharedFlags = require(Parent.SharedFlags)
local FFlagSignUpTrackFailedRequest = SharedFlags.FFlagSignUpTrackFailedRequest
local FFlagAuthValidatorStyleOverrides = SharedFlags.FFlagAuthValidatorStyleOverrides
local GetFFlagIssueTrackerUseFoundationIcon = require(AuthCommon.Flags.GetFFlagIssueTrackerUseFoundationIcon)

function v1.init(a1)
    -- Line: 110
    -- upvalues: u86 (val), IssueCondition (val), InputValidity (val), Roact (val), FFlagSignUpTrackFailedRequest (val)
    -- upvalues: Logger (val), tutils (val)
    local v1
    local validator = a1.props.validator

    assert((u86(validator)))

    local v2 = validator.getIssueMessageList()
    local v3 = validator.getDefaultIssues()
    local v4 = {}

    for k in pairs(v2) do
        v1 = false

        if v3[k] ~= IssueCondition.Hidden then
            v1 = true
        end

        v4[k] = v1
    end

    a1.state = {
        listOfIssuesOnDisplay = v4,
        issueMessageList = v2,
        issueCondition = v3,
        inputValidity = InputValidity.Unvalidated,
    }
    a1.isMounted = false
    a1.containerRef = Roact.createRef()

    function a1.validateText()
        -- Line: 138
        -- upvalues: a1 (val), u86 (upval), validator (val), InputValidity (upval)
        -- upvalues: FFlagSignUpTrackFailedRequest (upval), Logger (upval)
        local props = a1.props
        local networking = props.networking
        local textToValidate = props.textToValidate
        local validate = props.validate
        local validatorAdditionalProps = props.validatorAdditionalProps
        local issueCondition = a1.state.issueCondition

        assert((u86(validator)))

        ;(validate(networking, validator.validateFunction, textToValidate, issueCondition, validatorAdditionalProps)):andThen(
            function(a1_2)
                -- Line: 152
                -- upvalues: a1 (upval), InputValidity (upval), FFlagSignUpTrackFailedRequest (upval)
                spawn(function()
                    -- Line: 153
                    -- upvalues: a1 (upval), InputValidity (upval), a1_2 (val), FFlagSignUpTrackFailedRequest (upval)
                    local props = a1.props
                    local onTextValidated = props.onTextValidated
                    local textToValidate = props.textToValidate
                    local Invalid = InputValidity.Invalid

                    if a1.isMounted and a1_2.Input == textToValidate then
                        if textToValidate == "" then
                            Invalid = InputValidity.Unvalidated
                        elseif a1_2.InputValid then
                            Invalid = InputValidity.Valid
                        end

                        if onTextValidated then
                            if not FFlagSignUpTrackFailedRequest then
                                onTextValidated(a1_2.Input, Invalid)
                            else
                                onTextValidated(a1_2.Input, Invalid, a1_2.hasRequestFailed)
                            end
                        end

                        a1:setState({issueCondition = a1_2.IssueCondition, inputValidity = Invalid})

                        local updateIssueCondition = a1.props.updateIssueCondition

                        if updateIssueCondition then
                            updateIssueCondition(a1_2.IssueCondition)
                        end
                    end
                end)
            end,
            function(a1_2) -- Line: 189; upvalues: Logger (upval), a1 (upval), InputValidity (upval)
                Logger:warning((string.format("Input issueTracker error: %s", (tostring(a1_2)))))
                a1:setState({inputValidity = InputValidity.Unvalidated})
            end
        )
    end

    function a1.updateListOfIssuesOnDisplay() -- Line: 199; upvalues: a1 (val), IssueCondition (upval), tutils (upval)
        local v1, v2
        local height = a1.props.height
        local issueMessageList = a1.state.issueMessageList
        local issueCondition = a1.state.issueCondition
        local v3 = 0
        local u214 = {}
        local v4 = {}
        local v5 = {}
        local v6 = {}

        for k, v in pairs(
            a1.containerRef.current and a1.containerRef.current:GetChildren() or {}
        ) do
            if v:IsA("GuiObject") then
                v6[v.Name] = v.AbsoluteSize.Y
            end
        end

        for k2 in pairs(issueMessageList) do
            u214[k2] = false
            v1 = issueCondition[k2] == IssueCondition.Problematic

            if issueCondition[k2] ~= IssueCondition.Hidden then
                v2 = v6[k2] or 0
                table.insert(v4, k2)

                v3 = v3 + v2

                if not v1 then
                    table.insert(v5, #v4)
                end
            end
        end

        v3 = v3 + (#v4 - 1) * 5

        if height then
            local v7

            for i = #v5, 1, -1 do
                if not (height < v3) then
                    break
                end

                v7 = v5[i]
                v3 = v3 - (v6[v4[v7]] or 0) - 5

                table.remove(v4, v7)
            end

            for j = #v4, 1, -1 do
                if not (height < v3) then
                    break
                end

                v3 = v3 - (v6[v4[j]] or 0) - 5
                table.remove(v4, j)
            end
        end

        for k3, k4 in pairs(v4) do
            u214[k4] = true
        end

        spawn(function() -- Line: 276; upvalues: a1 (upval), tutils (upval), u214 (val)
            if a1.isMounted
                and not tutils.shallowEqual(u214, a1.state.listOfIssuesOnDisplay) then
                a1:setState({listOfIssuesOnDisplay = u214})
            end
        end)
    end
end

function v1.didMount(a1) -- Line: 288
    a1.isMounted = true
    a1.updateListOfIssuesOnDisplay()
end

function v1.willUnmount(a1) -- Line: 293
    a1.isMounted = false
end

function v1.didUpdate(a1, a2, a3)
    -- Line: 297
    -- upvalues: ArgCheck (val), tutils (val), FFlagSignUpTrackFailedRequest (val)
    -- types: a1: table, a2: table
    local props = a1.props
    local validator = props.validator
    local validatorAdditionalProps = props.validatorAdditionalProps
    local textToValidate = props.textToValidate

    if validator ~= a2.validator then
        ArgCheck.assert(validator == a2.validator, "IssueTracker expects the validator to never change")
    end

    if textToValidate ~= a2.textToValidate
        or not tutils.shallowEqual(validatorAdditionalProps, a2.validatorAdditionalProps) then
        spawn(function() -- Line: 311; upvalues: FFlagSignUpTrackFailedRequest (upval), a1 (val), textToValidate (val)
            if not FFlagSignUpTrackFailedRequest then
                wait(0.3)
            else
                local props = a1.props
                task.wait(if not props.debounceTime then 0.3 else props.debounceTime)
            end

            if textToValidate == a1.props.textToValidate then
                a1.validateText()
            end
        end)
    end

    a1.updateListOfIssuesOnDisplay()
end

function v1.render(a1)
    -- Line: 329
    -- upvalues: withStyle (val), u80 (val), FFlagAuthValidatorStyleOverrides (val), Roact (val), IssueCondition (val)
    -- upvalues: withLocalization (val), InputValidity (val), FitChildren (val)
    -- upvalues: GetFFlagIssueTrackerUseFoundationIcon (val), Icon (val), IconName (val), IconVariant (val)
    -- upvalues: IconSize (val), ImageSetLabel (val), GetImageData (val), FitTextLabel (val)
    local props = a1.props
    local height = props.height
    local issueMessageList = a1.state.issueMessageList
    local issueCondition = a1.state.issueCondition
    local listOfIssuesOnDisplay = a1.state.listOfIssuesOnDisplay

    return withStyle(function(a1_2)
        -- Line: 338
        -- upvalues: props (val), u80 (upval), FFlagAuthValidatorStyleOverrides (upval), a1 (val), Roact (upval)
        -- upvalues: issueMessageList (val), issueCondition (val), IssueCondition (upval), withLocalization (upval)
        -- upvalues: InputValidity (upval), FitChildren (upval), listOfIssuesOnDisplay (val)
        -- upvalues: GetFFlagIssueTrackerUseFoundationIcon (upval), Icon (upval), IconName (upval), IconVariant (upval)
        -- upvalues: IconSize (upval), ImageSetLabel (upval), GetImageData (upval), FitTextLabel (upval), height (val)
        local Font = a1_2.Font.CaptionBody.Font
        local u9 = a1_2.Font.BaseSize * a1_2.Font.CaptionBody.RelativeSize
        local contentTransparency = props.contentTransparency
        local checkmarkTransparency = props.checkmarkTransparency

        if not checkmarkTransparency then
            checkmarkTransparency = u80
        end

        local colorContentOverride = if not FFlagAuthValidatorStyleOverrides then
            a1_2.Theme.TextDefault.Color
        else
            if not props.colorContentOverride then
                a1_2.Theme.TextDefault.Color
            else
                props.colorContentOverride

        if not contentTransparency then
            local Transparency = a1_2.Theme.TextDefault.Transparency

            if Transparency ~= a1.textDefaultTransparency then
                a1.textDefaultTransparency = Transparency
                a1.textDefaultTransparencyBinding = Roact.createBinding(Transparency)
            end

            contentTransparency = a1.textDefaultTransparencyBinding
        end

        local u51 = Roact.joinBindings({content = contentTransparency, checkmark = checkmarkTransparency})
        local u52 = {}

        for k in pairs(issueMessageList) do
            table.insert(u52, k)
        end

        if props.sortProblematicIssues then
            table.sort(
                u52,
                function(a1, a2) -- Line: 368; upvalues: issueCondition (upval), IssueCondition (upval)
                    if issueCondition[a1] == IssueCondition.Problematic
                        and issueCondition[a2] ~= IssueCondition.Problematic then
                        return true
                    end

                    return false
                end
            )
        end

        return (withLocalization(issueMessageList)(function(a1_3)
            -- Line: 379
            -- upvalues: Roact (upval), a1 (upval), u52 (val), issueCondition (upval), IssueCondition (upval)
            -- upvalues: InputValidity (upval), FitChildren (upval), listOfIssuesOnDisplay (upval)
            -- upvalues: GetFFlagIssueTrackerUseFoundationIcon (upval), Icon (upval), IconName (upval)
            -- upvalues: IconVariant (upval), IconSize (upval), u51 (val), a1_2 (val), colorContentOverride (val)
            -- upvalues: ImageSetLabel (upval), GetImageData (upval), FitTextLabel (upval), Font (val), u9 (val)
            -- upvalues: contentTransparency (ref), height (upval), checkmarkTransparency (val)
            local FitFrame_2, X, createElement_4, createElement_6, createElement_7, createElement_8, createElement_9,
                v1, v2, v3, v4, v5, v6, v7, v8
            local v9 = {}
            local createElement = Roact.createElement
            local v10 = {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder}
            v10[Roact.Change.AbsoluteContentSize] = a1.updateListOfIssuesOnDisplay
            v9[1] = createElement("UIListLayout", v10)

            for i, v in ipairs(u52) do
                local u93 = issueCondition[v] == IssueCondition.Problematic

                if u93 then
                    u93 = a1.state.inputValidity ~= InputValidity.Unvalidated
                end

                createElement_4 = Roact.createElement
                FitFrame_2 = FitChildren.FitFrame
                v2 = {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    fitAxis = FitChildren.FitAxis.Height,
                    LayoutOrder = i,
                    Visible = listOfIssuesOnDisplay[v],
                }
                v3 = {
                    List = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            Padding = UDim.new(0, 7),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                }
                createElement_6 = Roact.createElement
                v4 = {LayoutOrder = 1, BackgroundTransparency = 1, Size = UDim2.new(0, 12, 0, 12)}
                v5 = {}

                if not GetFFlagIssueTrackerUseFoundationIcon() then
                    createElement_8 = Roact.createElement
                    v7 = {
                        BackgroundTransparency = 1,
                        Image = if not v8 then
                            GetImageData("LuaApp/icons/progress_small") or "LuaApp/icons/progress_small"
                        else
                            GetImageData("LuaApp/icons/navigation/close") or "LuaApp/icons/navigation/close",
                    }
                    v7.ImageColor3 = u93 and a1_2.Theme.Alert.Color or colorContentOverride
                    v7.ImageTransparency = u51:map(function(a1) -- Line: 430; types: a1: table
                        return (a1.content - 1) * (1 - a1.checkmark) + 1
                    end)
                    v7.Size = UDim2.new(1, 0, 1, 0)
                    v7.Position = UDim2.new(0.5, 0, 0.65, 0)
                    v7.AnchorPoint = Vector2.new(0.5, 0.5)
                    v6 = createElement_8(ImageSetLabel, v7)
                else
                    createElement_7 = Roact.createElement
                    v7 = {}
                    X = if not v8 then IconName.Check else IconName.X
                    v7.name = X
                    v7.variant = IconVariant.Filled
                    v7.size = IconSize.XSmall
                    v7.style = u51:map(function(a1)
                        -- Line: 414
                        -- upvalues: u93 (val), a1_2 (upval), colorContentOverride (upval)
                        -- types: a1: table
                        local v1 = {
                            Color3 = u93 and a1_2.Theme.Alert.Color or colorContentOverride,
                        }
                        v1.Transparency = (a1.content - 1) * (1 - a1.checkmark) + 1

                        return v1
                    end)
                    v7.Position = UDim2.new(0.5, 0, 0.65, 0)
                    v7.AnchorPoint = Vector2.new(0.5, 0.5)
                    v6 = createElement_7(Icon, v7)
                end

                v5.CheckMark = v6
                v3.CheckHolder = createElement_6("Frame", v4, v5)
                createElement_9 = Roact.createElement
                v4 = {
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    Size = UDim2.new(1, 0, 0, 0),
                    fitAxis = FitChildren.FitAxis.Height,
                    Text = v1[v],
                    Font = Font,
                    TextSize = u9,
                }
                v4.TextColor3 = u93 and a1_2.Theme.Alert.Color or colorContentOverride
                v4.TextTransparency = contentTransparency
                v4.TextXAlignment = Enum.TextXAlignment.Left
                v3.IssueLabel = createElement_9(FitTextLabel, v4)
                v9[v] = (createElement_4(FitFrame_2, v2, v3))
            end

            if height then
                local createElement_2 = Roact.createElement
                v10 = {Size = UDim2.new(1, 0, 0, height), BackgroundTransparency = 1}
                v10[Roact.Ref] = a1.containerRef
                v10.Position = checkmarkTransparency:map(function(a1) -- Line: 460
                    return UDim2.new(0, 19 * -a1, 0, 0)
                end)

                return createElement_2("Frame", v10, v9)
            end

            local createElement_3 = Roact.createElement
            local FitFrame = FitChildren.FitFrame
            v10 = {
                Size = UDim2.new(1, 0, 0, 0),
                fitAxis = FitChildren.FitAxis.Height,
                BackgroundTransparency = 1,
            }
            v10[Roact.Ref] = a1.containerRef
            v10.Position = checkmarkTransparency:map(function(a1) -- Line: 470
                return UDim2.new(0, 19 * -a1, 0, 0)
            end)

            return createElement_3(FitFrame, v10, v9)
        end))
    end)
end

v1 = RoactRodux.connect(
    nil,
    function(a1) -- Line: 479
        return {
            validate = function(a1_2, a2, a3, a4, a5) -- Line: 481; upvalues: a1 (val)
                return a1(a2(a1_2, a3, a4, a5))
            end,
        }
    end
)(v1)

return (RoactServices_3.connect({networking = RoactNetworking})(v1))