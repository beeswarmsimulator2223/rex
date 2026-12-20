-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.universal.ConversationDemo.createMockChatBackend
-- Decompile time: 12.54 ms

local HttpService = game:GetService("HttpService")
local Signals = require(script:FindFirstAncestor("ChatUIPrimitives").Parent.Signals)
local PlainTextContentModel = require(script.Parent.Parent.ContentKinds.PlainText.PlainTextContentModel)
local PresetContentModel = require(script.Parent.Parent.ContentKinds.Preset.PresetContentModel)
local EmojiContentModel = require(script.Parent.Parent.ContentKinds.Emoji.EmojiContentModel)
local MessageEnvelopeModel = require(script.Parent.Parent.MessageEnvelopeModel)
local MessageModel = require(script.Parent.Parent.MessageModel)

require(script.Parent.Parent.Types)

local u60 = table.freeze({{userId = "1", displayName = "Roblox"}, {userId = "156", displayName = "Builderman"}})

local function incomingPlainText(a1) -- Line: 74; types: a1: string
    return {kind = "plainText", text = a1}
end

local function incomingPreset(a1, a2) -- Line: 81; types: a1: string, a2: string
    return {kind = "preset", presetId = a1, displayText = a2}
end

local function incomingEmoji(a1, a2) -- Line: 89; types: a1: string, a2: string
    return {kind = "emoji", emojiId = a1, unicode = a2}
end

local v1 = table.freeze({
    "Switching to Bright blue, red team is stacked",
    "Who just bloxxed me off the tower??",
    "12 KOs and still top of the leaderboard, come get me",
    "gg! Sending you a friend request",
    "Where is everyone? The map is empty",
    "/regen the bridge is gone again",
    "Anyone on yellow want to team up?",
    "Got bloxxed by my own rocket lol",
    "Meet at the middle tower, bring a sword",
    "Friend request sent, let's run it back",
    "Changing teams, green has nobody",
    "Who keeps blowing up the house? /regen",
})
local u108 = table.freeze({
    {kind = "plainText", text = v1[1]},
    {kind = "plainText", text = v1[2]},
    {kind = "plainText", text = v1[3]},
    {kind = "plainText", text = v1[4]},
    {kind = "plainText", text = v1[5]},
    {kind = "plainText", text = v1[6]},
    {kind = "plainText", text = v1[7]},
    {kind = "plainText", text = v1[8]},
    {kind = "plainText", text = v1[9]},
    {kind = "plainText", text = v1[10]},
    {kind = "plainText", text = v1[11]},
    {kind = "plainText", text = v1[12]},
    {kind = "preset", presetId = "hello", displayText = "Hello"},
    {kind = "preset", presetId = "gg", displayText = "gg"},
    {kind = "emoji", emojiId = "party-popper", unicode = "🎉"},
})

local function acceptedSendOf(a1)
    -- Line: 137
    -- upvalues: PlainTextContentModel (val), PresetContentModel (val), EmojiContentModel (val)
    local v1 = a1.contents[1]

    if v1 == nil then
        return nil
    end

    local v2 = PlainTextContentModel.getDraft(v1)

    if v2 ~= nil then
        if v2.text == "" then
            return nil
        end

        return {kind = "plainText", text = v2.text}
    end

    local v3 = PresetContentModel.getDraft(v1)

    if v3 ~= nil then
        if v3.presetId ~= "" and v3.displayText ~= "" then
            return {kind = "preset", presetId = v3.presetId, displayText = v3.displayText}
        end

        return nil
    end

    local v4 = EmojiContentModel.getDraft(v1)

    if v4 == nil then
        return nil
    end

    if v4.emojiId ~= "" and v4.unicode ~= "" then
        return {kind = "emoji", emojiId = v4.emojiId, unicode = v4.unicode}
    end

    return nil
end

return {
    incomingIntervalSeconds = 2,
    welcomeText = "Welcome to Crossroads! Type /regen if someone wrecks the map.",
    create = function(a1, a2)
        -- Line: 177
        -- upvalues: Signals (val), MessageModel (val), MessageEnvelopeModel (val), u60 (val), acceptedSendOf (val)
        -- upvalues: HttpService (val), u108 (val)
        -- types: a1: string, a2: table?
        local u2 = {displayName = "You", userId = a1}
        local u4 = Random.new()

        local function nextInteger(a1, a2_2)
            -- Line: 185
            -- upvalues: a2 (val), u4 (val)
            -- types: a1: number, a2_2: number
            local random = if not a2 then nil else a2.random

            if random then
                return random:NextInteger(a1, a2_2)
            end

            return u4:NextInteger(a1, a2_2)
        end

        local function pick(a1) -- Line: 192; upvalues: a2 (val), u4 (val); types: a1: table
            local v1 = #a1
            local random = if not a2 then nil else a2.random

            return a1[if not random then u4:NextInteger(1, v1) else random:NextInteger(1, v1)]
        end

        local u10, u11 = Signals.createSignal({})
        local u12 = {}
        local u13 = 0

        local function nowMs() -- Line: 202; upvalues: a2 (val)
            local getNowMs = if not a2 then nil else a2.getNowMs

            if getNowMs then
                return getNowMs()
            end

            return DateTime.now().UnixTimestampMillis
        end

        local function appendEnvelope(a1) -- Line: 210; upvalues: u10 (val), u11 (val)
            local v1 = table.clone(u10(false))
            table.insert(v1, a1)
            u11(v1)
        end

        local function nextTimestamp() -- Line: 216; upvalues: u13 (ref), a2 (val)
            local getNowMs = if not a2 then nil else a2.getNowMs
            u13 = math.max(if not getNowMs then DateTime.now().UnixTimestampMillis else getNowMs(), u13 + 1)

            return u13
        end

        local function messageFromText(a1, a2_2, a3)
            -- Line: 221
            -- upvalues: MessageModel (upval), u13 (ref), a2 (val)
            -- types: a1: string, a3: number?
            local fromPlainText = MessageModel.fromPlainText
            local v1 = {}
            local v2 = a3

            if not v2 then
                local getNowMs = if not a2 then nil else a2.getNowMs
                u13 = math.max(if not getNowMs then DateTime.now().UnixTimestampMillis else getNowMs(), u13 + 1)
                v2 = u13
            end

            v1.sentAtUnixMilliseconds = v2
            v1.author = a2_2

            return fromPlainText(a1, v1)
        end

        local function messageFromAcceptedSend(a1, a2_2, a3)
            -- Line: 228
            -- upvalues: u13 (ref), a2 (val), MessageModel (upval)
            -- types: a1: table, a3: number?
            local v1 = {}
            local v2 = a3

            if not v2 then
                local getNowMs = if not a2 then nil else a2.getNowMs
                u13 = math.max(if not getNowMs then DateTime.now().UnixTimestampMillis else getNowMs(), u13 + 1)
                v2 = u13
            end

            v1.sentAtUnixMilliseconds = v2
            v1.author = a2_2

            if a1.kind == "preset" then
                return MessageModel.fromPreset(a1.presetId, a1.displayText, v1)
            end

            if a1.kind == "emoji" then
                return MessageModel.fromEmoji(a1.emojiId, a1.unicode, v1)
            end

            return MessageModel.fromPlainText(a1.text, v1)
        end

        local function appendMessage(a1) -- Line: 242; upvalues: MessageEnvelopeModel (upval), u10 (val), u11 (val)
            local v1 = MessageEnvelopeModel.incoming(a1)
            local v2 = table.clone(u10(false))

            table.insert(v2, v1)
            u11(v2)
        end

        local v1 = u60
        local v2 = #v1
        local random = if not a2 then nil else a2.random
        local v3 = v1[if not random then u4:NextInteger(1, v2) else random:NextInteger(1, v2)]
        local fromPlainText = MessageModel.fromPlainText
        v2 = {}
        local getNowMs = if not a2 then nil else a2.getNowMs
        u13 = math.max(if not getNowMs then DateTime.now().UnixTimestampMillis else getNowMs(), u13 + 1)
        v2.sentAtUnixMilliseconds = u13
        v2.author = v3
        v1 = fromPlainText("Welcome to Crossroads! Type /regen if someone wrecks the map.", v2)
        v3 = MessageEnvelopeModel.incoming(v1)
        v1 = table.clone(u10(false))

        table.insert(v1, v3)
        u11(v1)

        local function replaceEnvelope(a1, a2)
            -- Line: 248
            -- upvalues: u10 (val), u11 (val)
            -- types: a1: string, a2: function
            local v1 = u10(false)
            local v2 = table.clone(v1)

            for i, j in v1 do
                if j.stableId == a1 then
                    v2[i] = (a2(j))
                    u11(v2)

                    return
                end
            end
        end

        local function pushIncoming()
            -- Line: 307
            -- upvalues: u108 (upval), a2 (val), u4 (val), u60 (upval), messageFromAcceptedSend (val)
            -- upvalues: MessageEnvelopeModel (upval), u10 (val), u11 (val)
            local v1 = u108
            local v2 = #v1
            local random = if not a2 then nil else a2.random
            local v3 = v1[if not random then u4:NextInteger(1, v2) else random:NextInteger(1, v2)]
            local v4 = u60
            local v5 = #v4
            local random_2 = if not a2 then nil else a2.random
            v4 = messageFromAcceptedSend(v3, v4[if not random_2 then u4:NextInteger(1, v5) else random_2:NextInteger(1, v5)])
            v2 = MessageEnvelopeModel.incoming(v4)
            v5 = table.clone(u10(false))

            table.insert(v5, v2)
            u11(v5)
        end

        return {
            getMessageEnvelopes = u10,
            sendMessageDraft = function(a1)
                -- Line: 260
                -- upvalues: acceptedSendOf (upval), HttpService (upval), u13 (ref), a2 (val)
                -- upvalues: MessageEnvelopeModel (upval), u2 (val), u10 (val), u11 (val), u12 (val)
                -- upvalues: replaceEnvelope (val), messageFromAcceptedSend (val)
                local u3 = acceptedSendOf(a1)

                if u3 == nil then
                    return
                end

                local u8 = HttpService:GenerateGUID(false)
                local getNowMs = if not a2 then nil else a2.getNowMs
                u13 = math.max(if not getNowMs then DateTime.now().UnixTimestampMillis else getNowMs(), u13 + 1)
                local u26 = u13
                local deliveryOutcome = if not a2 then nil else a2.deliveryOutcome
                local deliveryDelaySeconds = if not a2 then nil else a2.deliveryDelaySeconds
                local v1 = MessageEnvelopeModel.sending(u8, a1, u2, u26)
                local v2 = table.clone(u10(false))

                table.insert(v2, v1)
                u11(v2)

                local u64 = nil

                local function resolveDelivery()
                    -- Line: 275
                    -- upvalues: u12 (upval), u64 (ref), replaceEnvelope (upval), u8 (val), a2 (upval)
                    -- upvalues: deliveryOutcome (val), MessageEnvelopeModel (upval), messageFromAcceptedSend (upval)
                    -- upvalues: u3 (val), u2 (upval), u26 (val)
                    u12[u64] = nil
                    replaceEnvelope(
                        u8,
                        function(a1)
                            -- Line: 277
                            -- upvalues: a2 (upval), deliveryOutcome (upval), MessageEnvelopeModel (upval)
                            -- upvalues: messageFromAcceptedSend (upval), u3 (upval), u2 (upval), u26 (upval)
                            if a1.direction == "outgoing"
                                and a1.payload.kind == "draft"
                                and a1.delivery.state == "sending" then
                                local getNowMs = if not a2 then nil else a2.getNowMs
                                local v1 = math.max(if not getNowMs then DateTime.now().UnixTimestampMillis else getNowMs(), a1.delivery.attemptedAtUnixMilliseconds)

                                if deliveryOutcome == "fail" then
                                    return MessageEnvelopeModel.failed(a1, v1)
                                end

                                return MessageEnvelopeModel.acknowledged(a1, messageFromAcceptedSend(u3, u2, u26), v1)
                            end

                            return a1
                        end
                    )
                end

                u64 = if deliveryDelaySeconds == nil then
                    task.defer(resolveDelivery)
                else
                    task.delay(deliveryDelaySeconds, resolveDelivery)
                u12[u64] = true
            end,
            startIncomingTraffic = function()
                -- Line: 313
                -- upvalues: u108 (upval), a2 (val), u4 (val), u60 (upval), messageFromAcceptedSend (val)
                -- upvalues: MessageEnvelopeModel (upval), u10 (val), u11 (val)
                local scheduleNext
                local u0 = false
                local u1 = nil

                function scheduleNext()
                    -- Line: 317
                    -- upvalues: u1 (ref), u0 (ref), u108 (upval), a2 (upval), u4 (upval), u60 (upval)
                    -- upvalues: messageFromAcceptedSend (upval), MessageEnvelopeModel (upval), u10 (upval), u11 (upval)
                    -- upvalues: scheduleNext (val)
                    u1 = task.delay(
                        2,
                        function()
                            -- Line: 318
                            -- upvalues: u1 (upval), u0 (upval), u108 (upval), a2 (upval), u4 (upval), u60 (upval)
                            -- upvalues: messageFromAcceptedSend (upval), MessageEnvelopeModel (upval), u10 (upval)
                            -- upvalues: u11 (upval), scheduleNext (upval)
                            u1 = nil

                            if u0 then
                                return
                            end

                            local v1 = u108
                            local v2 = #v1
                            local random = if not a2 then nil else a2.random
                            local v3 = v1[if not random then u4:NextInteger(1, v2) else random:NextInteger(1, v2)]
                            local v4 = u60
                            local v5 = #v4
                            local random_2 = if not a2 then nil else a2.random
                            v1 = v4[if not random_2 then u4:NextInteger(1, v5) else random_2:NextInteger(1, v5)]
                            v4 = messageFromAcceptedSend(v3, v1)
                            v2 = MessageEnvelopeModel.incoming(v4)
                            v5 = table.clone(u10(false))

                            table.insert(v5, v2)
                            u11(v5)
                            scheduleNext()
                        end
                    )
                end

                u1 = task.delay(
                    2,
                    function()
                        -- Line: 318
                        -- upvalues: u1 (ref), u0 (ref), u108 (upval), a2 (upval), u4 (upval), u60 (upval)
                        -- upvalues: messageFromAcceptedSend (upval), MessageEnvelopeModel (upval), u10 (upval)
                        -- upvalues: u11 (upval), scheduleNext (val)
                        u1 = nil

                        if u0 then
                            return
                        end

                        local v1 = u108
                        local v2 = #v1
                        local random = if not a2 then nil else a2.random
                        local v3 = v1[if not random then u4:NextInteger(1, v2) else random:NextInteger(1, v2)]
                        local v4 = u60
                        local v5 = #v4
                        local random_2 = if not a2 then nil else a2.random
                        v1 = v4[if not random_2 then u4:NextInteger(1, v5) else random_2:NextInteger(1, v5)]
                        v4 = messageFromAcceptedSend(v3, v1)
                        v2 = MessageEnvelopeModel.incoming(v4)
                        v5 = table.clone(u10(false))

                        table.insert(v5, v2)
                        u11(v5)
                        scheduleNext()
                    end
                )

                return function() -- Line: 330; upvalues: u0 (ref), u1 (ref)
                    u0 = true

                    if u1 ~= nil then
                        task.cancel(u1)

                        u1 = nil
                    end
                end
            end,
            destroy = function() -- Line: 339; upvalues: u12 (val)
                for i in u12 do
                    task.cancel(i)
                end

                table.clear(u12)
            end,
        }
    end,
    senderPool = u60,
    incomingLines = v1,
    incomingContents = u108,
}