-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.TitleAndParagraph
-- Decompile time: 8.27 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Roact = require(Parent.Roact)

require(Parent.React)

local RoactRodux = require(Parent.RoactRodux)
local withLocalization = require(Parent.Localization).withLocalization
local withStyle = require(Parent.UIBlox).Style.withStyle
local ArgCheck = require(Parent.ArgCheck)
local FitChildren = require(AuthCommon.Components.FitChildren)
local FitTextLabel = require(AuthCommon.Components.FitTextLabel)
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local v1 = Roact.PureComponent:extend("TitleAndParagraph")
local RegisterAuditContent = require(AuthCommon.Components.RegisterAuditContent)
local SharedFlags = require(Parent.SharedFlags)
local GetFFlagEnableAuditForSinglePageSignUp = SharedFlags.GetFFlagEnableAuditForSinglePageSignUp
local GetFFlagEnableAuditForSso = SharedFlags.GetFFlagEnableAuditForSso
v1.defaultProps = {
    layoutOrder = 0,
    textXAlignment = Enum.TextXAlignment.Left,
    paragraphTextKeys = {},
    paragraphTextArgs = {},
}

function v1.init(a1) -- Line: 47
    a1.parametersCache = {}
end

function v1:getCachedParameters(a2, a3) -- Line: 52; types: self: table, a2: string
    if type(a3) ~= "table" then
        return nil
    end

    local v1 = self.parametersCache[a2]

    if v1 then
        return v1
    end

    local v2 = {}

    for k, v in pairs(a3) do
        if type(k) == "string" then
            v2[k] = (tostring(v))
        end
    end

    self.parametersCache[a2] = v2

    return v2
end

local function v2(a1) -- Line: 79
    return "paragraphText" .. tostring(a1)
end

local function v3(a1) -- Line: 86
    return "paragraphTextTemplate" .. tostring(a1)
end

function v1.render(a1)
    -- Line: 90
    -- upvalues: ArgCheck (val), GetFFlagEnableAuditForSso (val), GetFFlagEnableAuditForSinglePageSignUp (val)
    -- upvalues: withLocalization (val), withStyle (val), FormFactor (val), Roact (val), FitTextLabel (val)
    -- upvalues: FitChildren (val), RegisterAuditContent (val)
    local v1
    local props = a1.props
    local formFactor = props.formFactor
    local layoutOrder = props.layoutOrder
    local titleTextKey = props.titleTextKey
    local paragraphTextKeys = props.paragraphTextKeys
    local width = props.width
    local textXAlignment = props.textXAlignment

    ArgCheck.isType(paragraphTextKeys, "table", "TitleAndParagraph expects paragraphTextKeys to be a table.")

    local u26 = UDim2.new(1, 0, 0, 0)

    if width then
        u26 = UDim2.new(0, width, 0, 0)
    end

    local v2 = {titleText = titleTextKey}

    for i, v in ipairs(paragraphTextKeys) do
        v2["paragraphText" .. tostring(i)] = v

        if GetFFlagEnableAuditForSso()
            and GetFFlagEnableAuditForSinglePageSignUp()
            and props.enableAuditContentCapture
            and type(v) == "table" then
            v1 = "paragraphTextTemplate" .. tostring(i)
            v2[v1] = v[1]
        end
    end

    if not GetFFlagEnableAuditForSso()
        and GetFFlagEnableAuditForSinglePageSignUp()
        and props.enableAuditContentCapture then
        v2.verificationLinkingTextTemplate = "Authentication.SignUp.Description.VerificationLinkingText.VariableButtonName"
    end

    return (withLocalization(v2)(function(a1_2)
        -- Line: 135
        -- upvalues: withStyle (upval), formFactor (val), FormFactor (upval), Roact (upval), FitTextLabel (upval)
        -- upvalues: textXAlignment (val), FitChildren (upval), paragraphTextKeys (val)
        -- upvalues: GetFFlagEnableAuditForSinglePageSignUp (upval), props (val), RegisterAuditContent (upval)
        -- upvalues: GetFFlagEnableAuditForSso (upval), a1 (val), layoutOrder (val), u26 (ref)
        return withStyle(function(a1_3)
            -- Line: 136
            -- upvalues: formFactor (upval), FormFactor (upval), Roact (upval), a1_2 (val), FitTextLabel (upval)
            -- upvalues: textXAlignment (upval), FitChildren (upval), paragraphTextKeys (upval)
            -- upvalues: GetFFlagEnableAuditForSinglePageSignUp (upval), props (upval), RegisterAuditContent (upval)
            -- upvalues: GetFFlagEnableAuditForSso (upval), a1 (upval), layoutOrder (upval), u26 (upval)
            local v1, v2, v3, v4, verificationLinkingTextTemplate
            local v5 = a1_3.Font.BaseSize * a1_3.Font.Title.RelativeSize
            local Font = a1_3.Font.Title.Font
            local v6 = 12
            local v7 = a1_3.Font.BaseSize * a1_3.Font.Body.RelativeSize
            local Font_2 = a1_3.Font.Body.Font

            if formFactor == FormFactor.COMPACT then
                v5 = a1_3.Font.BaseSize * a1_3.Font.Title.RelativeMinSize
                v6 = 5
                v7 = a1_3.Font.BaseSize * a1_3.Font.Body.RelativeMinSize
            end

            local v8 = 0
            local v9 = {
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, v6),
                    }
                ),
            }
            local titleText = a1_2.titleText
                and Roact.createElement(
                    FitTextLabel,
                    {
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        LayoutOrder = v8,
                        TextXAlignment = textXAlignment,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        Text = a1_2.titleText,
                        TextSize = v5,
                        Font = Font,
                        TextColor3 = a1_3.Theme.SystemPrimaryDefault.Color,
                        TextTransparency = a1_3.Theme.SystemPrimaryDefault.Transparency,
                        Size = UDim2.new(1, 0, 0, 0),
                        fitAxis = FitChildren.FitAxis.Height,
                    }
                )
            v9.Title = titleText
            local v10 = a1_3

            for i, v in ipairs(paragraphTextKeys) do
                v8 = v8 + 1
                v1 = "paragraphText" .. tostring(i)
                v2 = a1_2[v1]
                v9[v1] = (Roact.createElement(
                    FitTextLabel,
                    {
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        LayoutOrder = v8,
                        TextXAlignment = textXAlignment,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        Text = v2,
                        TextSize = v7,
                        Font = Font_2,
                        TextColor3 = v10.Theme.TextDefault.Color,
                        TextTransparency = v10.Theme.TextDefault.Transparency,
                        Size = UDim2.new(1, 0, 0, 0),
                        fitAxis = FitChildren.FitAxis.Height,
                    }
                ))

                if GetFFlagEnableAuditForSinglePageSignUp()
                    and props.enableAuditContentCapture
                    and RegisterAuditContent
                    and v2 then
                    v3 = "AuditContent_" .. v1
                    v4 = if type(v) ~= "table" then v else v[1]
                    verificationLinkingTextTemplate = if type(v) ~= "table" then
                        v2
                    else
                        if not GetFFlagEnableAuditForSso() then
                            a1_2.verificationLinkingTextTemplate
                        else
                            a1_2["paragraphTextTemplate" .. tostring(i)]
                    v9[v3] = (Roact.createElement(
                        RegisterAuditContent,
                        {
                            translationKey = v4,
                            translatedSourceString = verificationLinkingTextTemplate,
                            parameters = a1:getCachedParameters(v3, v),
                        }
                    ))
                end
            end

            return Roact.createElement(
                FitChildren.FitFrame,
                {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    LayoutOrder = layoutOrder,
                    Size = u26,
                    fitAxis = FitChildren.FitAxis.Height,
                },
                v9
            )
        end)
    end))
end

return (RoactRodux.connect(function(a1, a2) -- Line: 236
    return {formFactor = a1.FormFactor}
end)(v1))