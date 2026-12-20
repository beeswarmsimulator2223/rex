-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.fetchInGameRsvpPushUpsell
-- Decompile time: 28.51 ms

local HttpService = game:GetService("HttpService")
local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local Parent = VirtualEvents.Parent
local NotificationsUpsell = require(Parent.NotificationsUpsell)
local Promise = require(Parent.Promise)
local UrlBuilder_2 = require(Parent.UrlBuilder)
local UrlBuilder = UrlBuilder_2.UrlBuilder
local UrlBase = UrlBuilder_2.UrlBase

require(VirtualEvents.Common.InGameRsvpPushUpsellTypes)

local logger = require(VirtualEvents.logger)
local FIntInGameRsvpPushUpsellTimeoutMs = require(VirtualEvents.Flags.FIntInGameRsvpPushUpsellTimeoutMs)
local u33 = {OsPrompt = "PushNotificationsUpsellInGameOsPrompt", Settings = "PushNotificationsUpsellInGameSettings"}
local u34 = {"title", "body", "confirm"}
local u38 = {PromptType = u33}

function u38._sendRequest(a1, a2) -- Line: 60; upvalues: HttpService (val); types: a1: table, a2: function
    (HttpService:RequestInternal(a1)):Start(function(a1, a2_2) -- Line: 62; upvalues: a2 (val)
        a2(a2_2)
    end)
end

function u38._buildClientAttributes() -- Line: 66; upvalues: NotificationsUpsell (val)
    return NotificationsUpsell.PushPermissionClientAttributes.build()
end

local function getPromptsUrl(a1)
    -- Line: 70
    -- upvalues: UrlBuilder (val), UrlBase (val), HttpService (val)
    -- types: a1: table
    return (("%*&clientAttributes=%*"):format(
        UrlBuilder.new({
            path = "modals-api/v1/prompts",
            base = UrlBase.APIS,
            query = {entryPoint = "InExperienceEventRsvpGoing", promptStyle = "Modal"},
        })(),
        (HttpService:UrlEncode((HttpService:JSONEncode(a1))))
    ))
end

local function asTable(a1) -- Line: 84
    if type(a1) == "table" then
        return a1
    end

    return nil
end

local function readTranslations(a1) -- Line: 88
    local v1 = {}
    local v2 = if type(a1) ~= "table" then nil else a1
    local translations = if not v2 then nil else v2.translations or v2.Translations
    local v3 = if type(translations) ~= "table" then nil else translations

    if v3 then
        for i, j in v3 do
            if type(i) == "string" and type(j) == "string" then
                v1[i] = j
            end
        end
    end

    return v1
end

local function parsePrompt(a1) -- Line: 102; upvalues: u33 (val), readTranslations (val), u34 (val), logger (val)
    local v1, v2, v3, v4
    local v5 = if type(a1) ~= "table" then nil else a1
    local customPrompts = if not v5 then nil else v5.customPrompts

    if (if type(customPrompts) ~= "table" then nil else customPrompts) == nil then
        return nil
    end

    for i, j in {"OsPrompt", "Settings"} do
        v3 = u33[j]
        v4 = v2[v3]

        if v4 ~= nil then
            v1 = readTranslations(v4)

            for k, n in u34 do
                if v1[n] ~= nil and v1[n] ~= "" then
                    continue
                end

                logger:warning("In-game RSVP push upsell {} has no {} translation", v3, n)

                return nil
            end

            return {promptType = v3, path = j, translations = v1}
        end
    end

    return nil
end

local function request(a1, a2, a3)
    -- Line: 131
    -- upvalues: Promise (val), u38 (val)
    -- types: a1: string, a2: string, a3: string?
    return Promise.new(function(a1_2, a2_2) -- Line: 132; upvalues: u38 (upval), a1 (val), a2 (val), a3 (val)
        u38._sendRequest(
            {
                Url = a1,
                Method = a2,
                Headers = if a2 ~= "POST" then {Accept = "application/json"} else {["Content-Type"] = "application/json"},
                Body = a3,
            },
            function(a1_3)
                -- Line: 140
                -- upvalues: a2 (upval), a1_2 (val), a2_2 (val), a1 (upval)
                -- types: a1_3: table
                local v1
                local StatusCode = a1_3.StatusCode

                if a2 ~= "POST" then
                    v1 = StatusCode == 200
                else
                    v1 = false

                    if typeof(StatusCode) == "number" then
                        v1 = false

                        if StatusCode >= 200 then
                            v1 = StatusCode < 300
                        end
                    end
                end

                if v1 then
                    a1_2(a1_3)
                    return
                end

                a2_2((("%* %* failed: %*"):format(a2, a1, (tostring(a1_3.StatusCode)))))
            end
        )
    end)
end

function u38.fetch()
    -- Line: 161
    -- upvalues: Promise (val), FIntInGameRsvpPushUpsellTimeoutMs (val), logger (val), u38 (val), getPromptsUrl (val)
    -- upvalues: HttpService (val), parsePrompt (val)
    return Promise.new(function(a1)
        -- Line: 162
        -- upvalues: FIntInGameRsvpPushUpsellTimeoutMs (upval), logger (upval), u38 (upval), getPromptsUrl (upval)
        -- upvalues: Promise (upval), HttpService (upval), parsePrompt (upval)
        local u1 = false
        task.delay(
            FIntInGameRsvpPushUpsellTimeoutMs / 1000,
            function()
                -- Line: 171
                -- upvalues: u1 (ref), logger (upval), FIntInGameRsvpPushUpsellTimeoutMs (upval), a1 (val)
                if not u1 then
                    logger:warning("In-game RSVP push upsell request timed out after {} ms", FIntInGameRsvpPushUpsellTimeoutMs)

                    if not u1 then
                        u1 = true
                        a1(nil)
                    end
                end
            end
        )

        ;((u38._buildClientAttributes()):andThen(function(a1)
            -- Line: 182
            -- upvalues: getPromptsUrl (upval), Promise (upval), u38 (upval), HttpService (upval), parsePrompt (upval)
            -- types: a1: table
            if next(a1) == nil then
                return nil
            end

            local u7 = getPromptsUrl(a1)
            local new = Promise.new
            local u10 = "GET"
            local u11 = nil

            return (new(function(a1, a2) -- Line: 132; upvalues: u38 (upval), u7 (val), u10 (val), u11 (val)
                u38._sendRequest(
                    {
                        Url = u7,
                        Method = u10,
                        Headers = if u10 ~= "POST" then
                            {Accept = "application/json"}
                        else
                            {["Content-Type"] = "application/json"},
                        Body = u11,
                    },
                    function(a1_2)
                        -- Line: 140
                        -- upvalues: u10 (upval), a1 (val), a2 (val), u7 (upval)
                        -- types: a1_2: table
                        local v1
                        local StatusCode = a1_2.StatusCode

                        if u10 ~= "POST" then
                            v1 = StatusCode == 200
                        else
                            v1 = false

                            if typeof(StatusCode) == "number" then
                                v1 = false

                                if StatusCode >= 200 then
                                    v1 = StatusCode < 300
                                end
                            end
                        end

                        if v1 then
                            a1(a1_2)
                            return
                        end

                        a2((("%* %* failed: %*"):format(u10, u7, (tostring(a1_2.StatusCode)))))
                    end
                )
            end)):andThen(function(a1)
                -- Line: 187
                -- upvalues: HttpService (upval), Promise (upval), parsePrompt (upval)
                -- types: a1: table
                local success, err = pcall(function() -- Line: 188; upvalues: HttpService (upval), a1 (val)
                    return HttpService:JSONDecode(a1.Body)
                end)

                if not success then
                    return Promise.reject("invalid prompts response")
                end

                return (parsePrompt(err))
            end)
        end)):andThen(
            function(a1_2) -- Line: 164; upvalues: u1 (ref), a1 (val)
                if not u1 then
                    u1 = true
                    a1(a1_2)
                end
            end,
            function(a1_2) -- Line: 197; upvalues: u1 (ref), logger (upval), a1 (val)
                if not u1 then
                    logger:warning("In-game RSVP push upsell request failed: {}", (tostring(a1_2)))

                    if not u1 then
                        u1 = true
                        a1(nil)
                    end
                end
            end
        )
    end)
end

local function postPromptEvent(a1, a2)
    -- Line: 206
    -- upvalues: UrlBuilder (val), UrlBase (val), HttpService (val), Promise (val), u38 (val), logger (val)
    -- types: a1: string, a2: string
    local u8 = UrlBuilder.new({base = UrlBase.APIS, path = a1})()
    local u13 = HttpService:JSONEncode({promptType = a2, promptId = a2})
    local new_2 = Promise.new
    local u16 = "POST"

    ;(new_2(function(a1, a2) -- Line: 132; upvalues: u38 (upval), u8 (val), u16 (val), u13 (val)
        u38._sendRequest(
            {
                Url = u8,
                Method = u16,
                Headers = if u16 ~= "POST" then {Accept = "application/json"} else {["Content-Type"] = "application/json"},
                Body = u13,
            },
            function(a1_2) -- Line: 140; upvalues: u16 (upval), a1 (val), a2 (val), u8 (upval); types: a1_2: table
                local v1
                local StatusCode = a1_2.StatusCode

                if u16 ~= "POST" then
                    v1 = StatusCode == 200
                else
                    v1 = false

                    if typeof(StatusCode) == "number" then
                        v1 = false

                        if StatusCode >= 200 then
                            v1 = StatusCode < 300
                        end
                    end
                end

                if v1 then
                    a1(a1_2)
                    return
                end

                a2((("%* %* failed: %*"):format(u16, u8, (tostring(a1_2.StatusCode)))))
            end
        )
    end)):catch(function(a1) -- Line: 215; upvalues: logger (upval)
        logger:warning("In-game RSVP push upsell event failed: {}", (tostring(a1)))
    end)
end

function u38.reportImpression(a1) -- Line: 221; upvalues: postPromptEvent (val); types: a1: string
    postPromptEvent("modals-api/v1/prompts/impression", a1)
end

function u38.reportDismiss(a1) -- Line: 226; upvalues: postPromptEvent (val); types: a1: string
    postPromptEvent("modals-api/v1/prompts/dismiss", a1)
end

return u38