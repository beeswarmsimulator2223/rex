-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.VersionTitleDescriptionPage.useVersionTitleDescriptionPageViewModel
-- Decompile time: 7.14 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local PlaceVersionHistory = require(Parent.DataHydration.PlaceVersionHistory)
local GetVersionInformationStore = require(BuildExperience.Stores.GetVersionInformationStore)
local ConfigurationActionTelemetry = require(BuildExperience.Telemetry.ConfigurationActionTelemetry)
local FFlagBuildExperienceActionOutcomeTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceActionOutcomeTelemetry)
local FFlagBuildExperienceTitleDescriptionSaveFooter = require(BuildExperience.Flags.FFlagBuildExperienceTitleDescriptionSaveFooter)

require(script.Parent.VersionTitleDescriptionPageView)

local DataStatus = DataHydration.DataStatus

return function(a1)
    -- Line: 26
    -- upvalues: GetVersionInformationStore (val), PlaceVersionHistory (val), React (val), SignalsReact (val)
    -- upvalues: DataStatus (val), FFlagBuildExperienceActionOutcomeTelemetry (val), ConfigurationActionTelemetry (val)
    -- upvalues: FFlagBuildExperienceTitleDescriptionSaveFooter (val)
    -- types: a1: table
    local v1
    local u2 = GetVersionInformationStore()
    local u5 = PlaceVersionHistory.getPlaceVersionHistoryStore()
    local useMemo = React.useMemo
    local v2 = {a1.placeId, u5}
    local v3 = useMemo(
        function() -- Line: 29; upvalues: u5 (val), a1 (val)
            return u5.fetchHistory(a1.placeId)
        end,
        v2
    )
    local v4 = SignalsReact.useSignalState(v3.data)
    v2 = SignalsReact.useSignalState(v3.status)
    local v5 = SignalsReact.useSignalState(u2.getDraft)
    local v6 = if v5 == nil then nil else if v5.placeId ~= a1.placeId then nil else v5
    local v7 = if v4 == nil then nil else v4.placeVersions[1]
    local title_2 = if v7 == nil then nil else v7.title
    local description_2 = if v7 == nil then nil else v7.description
    local title = if v6 == nil then title_2 or "" else v6.title
    local description = if v6 == nil then description_2 or "" else v6.description
    local v8 = true

    if v2 ~= DataStatus.Ready then
        v8 = v2 == DataStatus.Failed
    end

    local u71 = true

    if v6 == nil then
        u71 = v8
    end

    local u75, u76 = React.useBinding("")
    local u80, u81 = React.useBinding("")
    local u85 = React.useRef("")
    local u89 = React.useRef("")
    local u93, u94 = React.useState(nil)
    local useEffect = React.useEffect
    local v9 = {u80, description, title, u93, u71, a1.placeId, u75}

    useEffect(
        function()
            -- Line: 51
            -- upvalues: u71 (val), u75 (val), u85 (val), u80 (val), u89 (val), u93 (val), a1 (val), title (val)
            -- upvalues: description (val), u76 (val), u81 (val), u94 (val)
            if not u71 then
                return
            end

            local v1 = true

            if (u75:getValue()) == u85.current then
                v1 = (u80:getValue()) ~= u89.current
            end

            if u93 == a1.placeId and v1 then
                return
            end

            u85.current = title
            u89.current = description

            u76(title)
            u81(description)
            u94(a1.placeId)
        end,
        v9
    )

    local useCallback = React.useCallback
    v9 = {u80, u93, a1.placeId, u75, u2}
    local u142 = useCallback(
        function()
            -- Line: 81
            -- upvalues: u93 (val), a1 (val), u75 (val), u80 (val), u85 (val), u89 (val), u2 (val)
            -- upvalues: FFlagBuildExperienceActionOutcomeTelemetry (upval), ConfigurationActionTelemetry (upval)
            if u93 ~= a1.placeId then
                return
            end

            local v1 = u75:getValue()
            local v2 = u80:getValue()

            if v1 == u85.current and v2 == u89.current then
                return
            end

            u2.setDraft(a1.placeId, v1, v2)

            if FFlagBuildExperienceActionOutcomeTelemetry then
                ConfigurationActionTelemetry.sendSuccess(
                    ConfigurationActionTelemetry.Action.VersionDetailsSave,
                    {placeId = a1.placeId},
                    nil,
                    {
                        changedFields = ConfigurationActionTelemetry.getChangedFields(v1 ~= u85.current, v2 ~= u89.current),
                    }
                )
            end

            u85.current = v1
            u89.current = v2
        end,
        v9
    )

    if not FFlagBuildExperienceTitleDescriptionSaveFooter then
        v1 = {u142}
        React.useEffect(
            function() -- Line: 119; upvalues: u142 (val)
                return u142
            end,
            v1
        )
    end

    local useCallback_2 = React.useCallback
    v1 = {a1.onBack, u142}
    local v10 = useCallback_2(
        function()
            -- Line: 124
            -- upvalues: FFlagBuildExperienceTitleDescriptionSaveFooter (upval), u142 (val), a1 (val)
            if not FFlagBuildExperienceTitleDescriptionSaveFooter then
                u142()
            end

            a1.onBack()
        end,
        v1
    )

    if not FFlagBuildExperienceTitleDescriptionSaveFooter then
        v9 = v10
    else
        local useCallback_3 = React.useCallback
        local v11 = {a1.onBack, u142}
        v9 = useCallback_3(
            function() -- Line: 132; upvalues: u142 (val), a1 (val)
                u142()
                a1.onBack()
            end,
            v11
        )
    end

    return {
        isReady = u93 == a1.placeId,
        onBack = v10,
        onDescriptionChanged = u81,
        onFocusLost = u142,
        onSave = v9,
        onTitleChanged = u76,
        titleText = u75,
        descriptionText = u80,
        layoutOrder = a1.layoutOrder,
        testId = a1.testId,
    }
end