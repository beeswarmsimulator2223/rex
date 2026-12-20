-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.SduiSubmitInterestTagsAction
-- Decompile time: 32.20 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local Foundation = require(Parent.Foundation)
local HttpCanceller = require(Parent.Http).NetworkLayers.HttpCanceller
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local getSduiPageEntrySnackbarStore = require(Parent.SduiSharedUtilities).getSduiPageEntrySnackbarStore
local UserSignals = require(Parent.UserSignals)
local SduiActionType = SduiCoreSystem.SduiActionType
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getSduiClientPageScope = SduiCoreSystem.getSduiClientPageScope
local getStringParam = SduiCoreSystem.SduiActionParams.getStringParam
local PostSendUserSignals = UserSignals.PostSendUserSignals
local UserSignalTypes = UserSignals.UserSignalTypes
local u32 = {}
local u34 = HttpCanceller.currentSession()

local function showErrorSnackbar(a1, a2)
    -- Line: 27
    -- upvalues: getSduiPageEntrySnackbarStore (val), Foundation (val)
    -- types: a2: string
    (getSduiPageEntrySnackbarStore()).show(
        a2,
        {
            title = a1.dependencies.localization:Format("Feature.Toast.NetworkingError.SomethingIsWrong"),
            icon = Foundation.Enums.IconName.TriangleExclamation,
        }
    )
end

local function reportError(a1, a2, a3, a4)
    -- Line: 34
    -- upvalues: SduiActionType (val)
    -- types: a3: string, a4: string?
    a1.dependencies.logger.reportError(
        a2,
        {name = SduiActionType.SubmitInterestTags, message = a3, propName = a4},
        a1.appPage
    )
end

local function getTagIds(a1) -- Line: 42
    local v1 = {}

    if typeof(a1) ~= "table" then
        return v1
    end

    for i, v in ipairs(a1) do
        if typeof(v) == "string" and v ~= "" then
            table.insert(v1, v)
        end
    end

    return v1
end

local function withoutTagIds(a1, a2) -- Line: 56; types: a1: table, a2: table
    local v1 = {}

    for i, j in a1 do
        if not a2[j] then
            table.insert(v1, j)
        end
    end

    return v1
end

local function isAllSuccess(a1, a2) -- Line: 66; types: a2: number
    local v1
    local responseBody = if typeof(a1) ~= "table" then nil else a1.responseBody
    local userSignalEventsResponse = if typeof(responseBody) ~= "table" then
        nil
    else
        responseBody.userSignalEventsResponse

    if typeof(userSignalEventsResponse) ~= "table" or #userSignalEventsResponse ~= a2 then
        return false
    end

    for i = 1, a2 do
        v1 = userSignalEventsResponse[i]

        if typeof(v1) == "table" and v1.statusCode == "Success" then
            continue
        end

        return false
    end

    return true
end

return function(a1, a2, a3)
    -- Line: 88
    -- upvalues: SduiErrorType (val), SduiActionType (val), getStringParam (val), HttpCanceller (val), u34 (ref)
    -- upvalues: u32 (ref), getTagIds (val), showErrorSnackbar (val), withoutTagIds (val), UserSignalTypes (val)
    -- upvalues: getSduiClientPageScope (val), PostSendUserSignals (val), isAllSuccess (val)
    local actionParams

    if (if not a1 then nil else a1.actionParams) == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "Missing actionParams", name = SduiActionType.SubmitInterestTags},
            a3.appPage
        )
        return
    end

    local u21 = getStringParam(actionParams, "formId")

    if u21 ~= nil and u21 ~= "" then
        local configKey = a3.configKey

        if configKey == nil then
            a3.dependencies.logger.reportError(
                SduiErrorType.FailedToExecuteAction,
                {
                    message = "Missing sduiContext.configKey",
                    name = SduiActionType.SubmitInterestTags,
                },
                a3.appPage
            )
            return
        end

        local u36 = HttpCanceller.currentSession()

        if u34 ~= u36 then
            u32 = {}
            u34 = u36
        end

        local v1 = u32[configKey]

        if v1 and v1[u21] then
            return
        end

        local v2 = getTagIds(actionParams.likedTagIds)
        local v3 = getTagIds(actionParams.dislikedTagIds)

        if #v2 == 0 and #v3 == 0 then
            return
        end

        local appPage = a3.appPage

        if appPage ~= nil and appPage ~= "" then
            local v4 = {}

            for i, j in v3 do
                v4[j] = true
            end

            local v5 = {}

            for k, n in v2 do
                if v4[n] then
                    v5[n] = true
                end
            end

            if next(v5) ~= nil then
                a3.dependencies.logger.reportError(
                    SduiErrorType.InvalidActionParams,
                    {
                        message = "Interest tags are both liked and disliked",
                        name = SduiActionType.SubmitInterestTags,
                    },
                    a3.appPage
                )

                v2 = withoutTagIds(v2, v5)
                v3 = withoutTagIds(v3, v5)
            end

            local u110 = {id = u21}
            u110.assetType = UserSignalTypes.AssetType.InterestTag
            u110.signalOrigin = {productSurface = appPage}
            local u119 = {}

            local function addEvent(a1, a2)
                -- Line: 159
                -- upvalues: u119 (val), u110 (val), UserSignalTypes (upval)
                -- types: a1: table
                if #a1 > 0 then
                    table.insert(
                        u119,
                        {
                            signalValue = {listStringValue = a1},
                            signalEntity = u110,
                            signalValueType = UserSignalTypes.SignalValueType.ListString,
                            signalType = a2,
                        }
                    )
                end
            end

            addEvent(v2, UserSignalTypes.SignalType.InterestTagLike)
            addEvent(v3, UserSignalTypes.SignalType.InterestTagDislike)

            if #u119 == 0 then
                return
            end

            local u140 = getSduiClientPageScope(configKey)
            local u146 = getStringParam(actionParams, "successFieldName")

            local function setSuccess(a1) -- Line: 178; upvalues: u146 (val), u140 (val); types: a1: string?
                if u146 ~= nil and u146 ~= "" then
                    u140.set(u146, a1)
                end
            end

            local u151 = v1

            if not u151 then
                u151 = {}
            end

            u32[configKey] = u151
            u151[u21] = true

            local function clearPending() -- Line: 187; upvalues: u151 (val), u21 (val), u32 (upval), configKey (val)
                u151[u21] = nil

                if next(u151) == nil then
                    u32[configKey] = nil
                end
            end

            local function onFailure(a1)
                -- Line: 194
                -- upvalues: u36 (val), HttpCanceller (upval), u151 (val), u21 (val), u32 (upval), configKey (val)
                -- upvalues: showErrorSnackbar (upval), a3 (val), SduiErrorType (upval), SduiActionType (upval)
                if u36 ~= HttpCanceller.currentSession() then
                    return
                end

                u151[u21] = nil

                if next(u151) == nil then
                    u32[configKey] = nil
                end

                showErrorSnackbar(a3, configKey)

                local ActionNetworkRequestFailed = SduiErrorType.ActionNetworkRequestFailed
                local v1 = tostring(a1)

                a3.dependencies.logger.reportError(
                    ActionNetworkRequestFailed,
                    {name = SduiActionType.SubmitInterestTags, message = v1},
                    a3.appPage
                )
            end

            if u146 ~= nil and u146 ~= "" then
                u140.set(u146, nil)
            end

            local success, err = pcall(function()
                -- Line: 205
                -- upvalues: PostSendUserSignals (upval), a3 (val), u119 (val), u36 (val), HttpCanceller (upval)
                -- upvalues: isAllSuccess (upval), u151 (val), u21 (val), u32 (upval), configKey (val)
                -- upvalues: showErrorSnackbar (upval), SduiErrorType (upval), SduiActionType (upval), u146 (val)
                -- upvalues: u140 (val), onFailure (val)
                ((PostSendUserSignals(a3.dependencies.networking, u119)):andThen(function(a1)
                    -- Line: 206
                    -- upvalues: u36 (upval), HttpCanceller (upval), isAllSuccess (upval), u119 (upval), u151 (upval)
                    -- upvalues: u21 (upval), u32 (upval), configKey (upval), showErrorSnackbar (upval), a3 (upval)
                    -- upvalues: SduiErrorType (upval), SduiActionType (upval), u146 (upval), u140 (upval)
                    if u36 ~= HttpCanceller.currentSession() then
                        return
                    end

                    if isAllSuccess(a1, #u119) then
                        if u146 ~= nil and u146 ~= "" then
                            u140.set(u146, "true")
                        end

                        u151[u21] = nil

                        if next(u151) == nil then
                            u32[configKey] = nil
                        end

                        return
                    end

                    if u36 ~= HttpCanceller.currentSession() then
                        return
                    end

                    u151[u21] = nil

                    if next(u151) == nil then
                        u32[configKey] = nil
                    end

                    showErrorSnackbar(a3, configKey)

                    local v1 = a3
                    local ActionNetworkRequestFailed = SduiErrorType.ActionNetworkRequestFailed
                    local v2 = tostring("User signal response was incomplete or an event was rejected")

                    v1.dependencies.logger.reportError(
                        ActionNetworkRequestFailed,
                        {name = SduiActionType.SubmitInterestTags, message = v2},
                        v1.appPage
                    )
                end)):catch(onFailure)
            end)

            if not success then
                if u36 ~= HttpCanceller.currentSession() then
                    return
                end

                u151[u21] = nil

                if next(u151) == nil then
                    u32[configKey] = nil
                end

                showErrorSnackbar(a3, configKey)

                local ActionNetworkRequestFailed = SduiErrorType.ActionNetworkRequestFailed
                local v6 = tostring(err)

                a3.dependencies.logger.reportError(
                    ActionNetworkRequestFailed,
                    {name = SduiActionType.SubmitInterestTags, message = v6},
                    a3.appPage
                )
            end

            return
        end

        a3.dependencies.logger.reportError(
            SduiErrorType.FailedToExecuteAction,
            {message = "Missing sduiContext.appPage", name = SduiActionType.SubmitInterestTags},
            a3.appPage
        )

        showErrorSnackbar(a3, configKey)

        return
    end

    a3.dependencies.logger.reportError(
        SduiErrorType.InvalidActionParams,
        {
            message = "Missing actionParam: formId",
            propName = "formId",
            name = SduiActionType.SubmitInterestTags,
        },
        a3.appPage
    )
end