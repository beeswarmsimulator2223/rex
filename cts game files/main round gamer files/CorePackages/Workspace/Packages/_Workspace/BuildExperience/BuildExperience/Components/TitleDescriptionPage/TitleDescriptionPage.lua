-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.TitleDescriptionPage.TitleDescriptionPage
-- Decompile time: 19.84 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local GameConfigurationActions = require(BuildExperience.utils.GameConfigurationActions)
local ConfigurationActionTelemetry = require(BuildExperience.Telemetry.ConfigurationActionTelemetry)
local FFlagBuildExperienceActionOutcomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local FFlagBuildExperienceTitleDescriptionSaveFooter = require(BuildExperience.Flags.FFlagBuildExperienceTitleDescriptionSaveFooter)
local OverflowMenuPageShell = require(BuildExperience.Components.BuildPillMenu.OverflowMenuPageShell)
local Button = Foundation.Button
local IconButton = Foundation.IconButton
local Text = Foundation.Text
local TextArea = Foundation.TextArea
local TextInput = Foundation.TextInput
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local Action = ConfigurationActionTelemetry.Action
local FailureReason = ConfigurationActionTelemetry.FailureReason

local function isSameText(a1, a2, a3) -- Line: 46; types: a1: table?, a2: string, a3: string
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.title == a2 then
            v1 = a1.description == a3
        end
    end

    return v1
end

local function getSaveParameters(a1, a2, a3)
    -- Line: 50
    -- upvalues: ConfigurationActionTelemetry (val)
    -- types: a1: table, a2: string, a3: string
    return {
        changedFields = ConfigurationActionTelemetry.getChangedFields(a2 ~= a1.title, a3 ~= a1.description),
    }
end

local function logSaveSuccess(a1, a2, a3, a4)
    -- Line: 59
    -- upvalues: ConfigurationActionTelemetry (val), Action (val)
    -- types: a1: table, a2: number, a3: string, a4: string
    local v1
    local current = a1.current

    if current.loggedSuccess then
        local logged = current.logged
        v1 = false

        if logged ~= nil then
            v1 = false

            if logged.title == a3 then
                v1 = logged.description == a4
            end
        end

        if v1 then
            return
        end
    end

    local sendSuccess = ConfigurationActionTelemetry.sendSuccess
    local ExperienceDetailsSave = Action.ExperienceDetailsSave
    local saved = current.saved

    sendSuccess(
        ExperienceDetailsSave,
        {universeId = a2},
        nil,
        {
            changedFields = ConfigurationActionTelemetry.getChangedFields(a3 ~= saved.title, a4 ~= saved.description),
        }
    )

    v1 = {title = a3, description = a4}
    a1.current = {loggedSuccess = true, saved = v1, logged = v1}
end

local function logSaveFailure(a1, a2, a3, a4, a5)
    -- Line: 74
    -- upvalues: ConfigurationActionTelemetry (val), Action (val), FailureReason (val)
    -- types: a1: table, a2: number, a3: string, a4: string
    local current = a1.current
    local logged = current.logged
    local v1 = false

    if logged ~= nil then
        v1 = false

        if logged.title == a3 then
            v1 = logged.description == a4
        end
    end

    if v1 then
        return
    end

    local sendFailure = ConfigurationActionTelemetry.sendFailure
    local ExperienceDetailsSave = Action.ExperienceDetailsSave
    local v2 = {reason = FailureReason.RequestFailed, error = a5}
    local saved = current.saved

    sendFailure(
        ExperienceDetailsSave,
        {universeId = a2},
        v2,
        nil,
        {
            changedFields = ConfigurationActionTelemetry.getChangedFields(a3 ~= saved.title, a4 ~= saved.description),
        }
    )

    a1.current = {loggedSuccess = false, saved = current.saved, logged = {title = a3, description = a4}}
end

if FFlagBuildExperienceTitleDescriptionSaveFooter then
    return function(a1)
        -- Line: 225
        -- upvalues: React (val), useLocalization (val), LocalizationStrings (val)
        -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (val), GameConfigurationActions (val)
        -- upvalues: logSaveSuccess (val), logSaveFailure (val), OverflowMenuPageShell (val), View (val)
        -- upvalues: TextInput (val), TextArea (val), Text (val), Button (val), InputSize (val), ButtonVariant (val)
        -- types: a1: table
        local v1 = a1.testId or "title-description-page"
        local u4 = a1.titleText or ""
        local u6 = a1.descriptionText or ""
        local u10, u11 = React.useBinding(u4)
        local u15, u16 = React.useBinding(u6)
        local v2 = useLocalization({
            descriptionLabel = LocalizationStrings.TITLE_DESCRIPTION_DESCRIPTION_LABEL,
            save = LocalizationStrings.TITLE_DESCRIPTION_SAVE,
            saveError = LocalizationStrings.TITLE_DESCRIPTION_SAVE_ERROR,
            title = LocalizationStrings.TITLE_DESCRIPTION_TITLE,
            titleLabel = LocalizationStrings.TITLE_DESCRIPTION_TITLE_LABEL,
        })
        local u36 = if not FFlagBuildExperienceActionOutcomeTelemetry then
            nil
        else
            React.useRef({loggedSuccess = false, saved = {title = u4, description = u6}})
        local v3, u41 = React.useState(false)
        local v4, u46 = React.useState(false)
        local useCallback = React.useCallback
        local v5 = {a1.onBack}
        local u53 = useCallback(
            function() -- Line: 248; upvalues: a1 (val)
                a1.onBack()
            end,
            v5
        )

        return React.createElement(
            OverflowMenuPageShell,
            {
                layoutOrder = a1.layoutOrder,
                title = v2.title,
                onClose = u53,
                isCloseDisabled = v3,
                testId = v1,
                content = React.createElement(
                    View,
                    {tag = "col gap-xlarge size-full-0 auto-y padding-y-large"},
                    {
                        TitleInput = React.createElement(
                            TextInput,
                            {
                                LayoutOrder = 1,
                                isDisabled = v3,
                                label = v2.titleLabel,
                                placeholder = a1.titlePlaceholder,
                                text = u10,
                                width = UDim.new(1, 0),
                                onChanged = function(a1) -- Line: 307; upvalues: u11 (val), u46 (val); types: a1: string
                                    u11(a1)
                                    u46(false)
                                end,
                                testId = ("%*-title-input"):format(v1),
                            }
                        ),
                        DescriptionInput = React.createElement(
                            TextArea,
                            {
                                LayoutOrder = 2,
                                numLines = 6,
                                isDisabled = v3,
                                label = v2.descriptionLabel,
                                placeholder = a1.descriptionPlaceholder,
                                text = u15,
                                width = UDim.new(1, 0),
                                onChanged = function(a1) -- Line: 321; upvalues: u16 (val), u46 (val); types: a1: string
                                    u16(a1)
                                    u46(false)
                                end,
                                testId = ("%*-description-input"):format(v1),
                            }
                        ),
                        SaveRow = React.createElement(
                            View,
                            {
                                LayoutOrder = 3,
                                tag = "row align-x-right align-y-center gap-medium size-full-0 auto-y",
                            },
                            {
                                Error = if not v4 then
                                    nil
                                else
                                    React.createElement(
                                        Text,
                                        {
                                            LayoutOrder = 1,
                                            tag = "fill auto-y text-body-small text-wrap text-align-x-left content-alert",
                                            Text = v2.saveError,
                                            testId = ("%*-save-error"):format(v1),
                                        }
                                    ),
                                Save = React.createElement(
                                    Button,
                                    {
                                        LayoutOrder = 2,
                                        isLoading = v3,
                                        onActivated = React.useCallback(
                                            function()
                                                -- Line: 253
                                                -- upvalues: a1 (val), u10 (val), u15 (val), u4 (val), u6 (val)
                                                -- upvalues: u53 (val), u41 (val), u46 (val)
                                                -- upvalues: GameConfigurationActions (upval)
                                                -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval)
                                                -- upvalues: logSaveSuccess (upval), u36 (val), logSaveFailure (upval)
                                                local universeId = a1.universeId
                                                local u5 = u10:getValue()
                                                local u9 = u15:getValue()

                                                if universeId == nil then
                                                    u53()
                                                    return
                                                end

                                                if u5 == u4 and u9 == u6 then
                                                    u53()
                                                    return
                                                end

                                                u41(true)
                                                u46(false)

                                                local v1 = GameConfigurationActions.updateTitleDescription(universeId, u5, u9)

                                                if FFlagBuildExperienceActionOutcomeTelemetry then
                                                    v1 = v1:andThen(function()
                                                        -- Line: 271
                                                        -- upvalues: logSaveSuccess (upval), u36 (upval)
                                                        -- upvalues: universeId (val), u5 (val), u9 (val)
                                                        logSaveSuccess(u36, universeId, u5, u9)
                                                    end)
                                                end

                                                ;(v1:andThen(function() -- Line: 275; upvalues: u41 (upval), u53 (upval)
                                                    u41(false)
                                                    u53()
                                                end)):catch(function(a1)
                                                    -- Line: 279
                                                    -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval)
                                                    -- upvalues: logSaveFailure (upval), u36 (upval), universeId (val)
                                                    -- upvalues: u5 (val), u9 (val), u41 (upval), u46 (upval)
                                                    warn((("[BuildExperience] Failed to save title and description: %*"):format((tostring(a1)))))

                                                    if FFlagBuildExperienceActionOutcomeTelemetry then
                                                        logSaveFailure(u36, universeId, u5, u9, a1)
                                                    end

                                                    u41(false)
                                                    u46(true)
                                                end)
                                            end,
                                            {u53, u10, u15, u4, u6, a1.universeId}
                                        ),
                                        size = InputSize.Small,
                                        testId = ("%*-save"):format(v1),
                                        text = v2.save,
                                        variant = ButtonVariant.Emphasis,
                                        width = UDim.new(0.5, 0),
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end
end

return function(a1)
    -- Line: 99
    -- upvalues: React (val), useLocalization (val), LocalizationStrings (val)
    -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (val), GameConfigurationActions (val), logSaveSuccess (val)
    -- upvalues: logSaveFailure (val), View (val), IconButton (val), IconName (val), InputSize (val)
    -- upvalues: ButtonVariant (val), Text (val), TextInput (val), TextArea (val)
    -- types: a1: table
    local v1 = a1.testId or "title-description-page"
    local u4 = a1.titleText or ""
    local u6 = a1.descriptionText or ""
    local u10, v2 = React.useBinding(u4)
    local u15, v3 = React.useBinding(u6)
    local v4 = useLocalization({
        descriptionLabel = LocalizationStrings.TITLE_DESCRIPTION_DESCRIPTION_LABEL,
        title = LocalizationStrings.TITLE_DESCRIPTION_TITLE,
        titleLabel = LocalizationStrings.TITLE_DESCRIPTION_TITLE_LABEL,
    })
    local descriptionLabel = v4.descriptionLabel
    local title = v4.title
    local titleLabel = v4.titleLabel
    local u35 = if not FFlagBuildExperienceActionOutcomeTelemetry then
        nil
    else
        React.useRef({loggedSuccess = false, saved = {title = u4, description = u6}})
    local useCallback = React.useCallback
    local v5 = {u15, u6, u4, a1.universeId, u10}
    local u51 = useCallback(
        function()
            -- Line: 123
            -- upvalues: a1 (val), u10 (val), u15 (val), u4 (val), u6 (val), GameConfigurationActions (upval)
            -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval), logSaveSuccess (upval), u35 (val)
            -- upvalues: logSaveFailure (upval)
            local universeId = a1.universeId

            if universeId == nil then
                return
            end

            local u5 = u10:getValue()
            local u9 = u15:getValue()

            if u5 == u4 and u9 == u6 then
                return
            end

            local v1 = GameConfigurationActions.updateTitleDescription(universeId, u5, u9)

            if FFlagBuildExperienceActionOutcomeTelemetry then
                v1 = v1:andThen(function()
                    -- Line: 138
                    -- upvalues: logSaveSuccess (upval), u35 (upval), universeId (val), u5 (val), u9 (val)
                    logSaveSuccess(u35, universeId, u5, u9)
                end)
            end

            v1:catch(function(a1)
                -- Line: 142
                -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval), logSaveFailure (upval), u35 (upval)
                -- upvalues: universeId (val), u5 (val), u9 (val)
                warn((("[BuildExperience] Failed to save title and description: %*"):format((tostring(a1)))))

                if FFlagBuildExperienceActionOutcomeTelemetry then
                    logSaveFailure(u35, universeId, u5, u9, a1)
                end
            end)
        end,
        v5
    )
    local v6 = {u51}

    React.useEffect(
        function() -- Line: 158; upvalues: u51 (val)
            return u51
        end,
        v6
    )

    return React.createElement(
        View,
        {
            LayoutOrder = a1.layoutOrder,
            tag = {
                ["composition-layout-detail"] = true,
                ["col align-x-center size-full bg-surface-0"] = true,
            },
            testId = v1,
        },
        {
            Header = React.createElement(
                View,
                {
                    LayoutOrder = 1,
                    tag = "composition-content-header row align-y-center gap-small size-full-0 auto-y padding-y-medium",
                    testId = ("%*-header"):format(v1),
                },
                {
                    Back = React.createElement(
                        IconButton,
                        {
                            LayoutOrder = 1,
                            isCircular = true,
                            icon = IconName.ArrowLargeLeft,
                            onActivated = React.useCallback(
                                function() -- Line: 162; upvalues: u51 (val), a1 (val)
                                    u51()
                                    a1.onBack()
                                end,
                                {a1.onBack, u51}
                            ),
                            size = InputSize.Medium,
                            variant = ButtonVariant.Utility,
                            testId = ("%*-back"):format(v1),
                        }
                    ),
                    Title = React.createElement(
                        Text,
                        {
                            LayoutOrder = 2,
                            tag = "fill auto-y text-heading-medium text-align-x-left text-truncate-end content-emphasis",
                            Text = title,
                        }
                    ),
                }
            ),
            Content = React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = "composition-content-body col gap-xlarge size-full-0 auto-y padding-y-large",
                    testId = ("%*-content-body"):format(v1),
                },
                {
                    TitleInput = React.createElement(
                        TextInput,
                        {
                            LayoutOrder = 1,
                            label = titleLabel,
                            placeholder = a1.titlePlaceholder,
                            text = u10,
                            width = UDim.new(1, 0),
                            onChanged = v2,
                            onFocusLost = u51,
                            testId = ("%*-title-input"):format(v1),
                        }
                    ),
                    DescriptionInput = React.createElement(
                        TextArea,
                        {
                            LayoutOrder = 2,
                            numLines = 4,
                            label = descriptionLabel,
                            placeholder = a1.descriptionPlaceholder,
                            text = u15,
                            width = UDim.new(1, 0),
                            onChanged = v3,
                            onFocusLost = u51,
                            testId = ("%*-description-input"):format(v1),
                        }
                    ),
                }
            ),
        }
    )
end