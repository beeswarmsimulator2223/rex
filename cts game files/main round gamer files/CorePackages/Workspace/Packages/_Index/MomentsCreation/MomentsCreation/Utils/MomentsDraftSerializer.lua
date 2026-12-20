-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.MomentsDraftSerializer
-- Decompile time: 9.95 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent

require(Parent.MomentsTypes)

local FFlagMomentsTTSDraftRestore = require(MomentsCreation.Flags.FFlagMomentsTTSDraftRestore)

local function encodeUDim2(a1) -- Line: 91; types: a1: userdata
    return {
        xScale = a1.X.Scale,
        xOffset = a1.X.Offset,
        yScale = a1.Y.Scale,
        yOffset = a1.Y.Offset,
    }
end

local function encodeColor3(a1) -- Line: 100; types: a1: UDim2
    return {r = a1.R, g = a1.G, b = a1.B}
end

local function encodeTextOverlay(a1) -- Line: 104
    local textOverlayStyle = a1.textOverlayStyle
    local v1 = {}
    local position = a1.position
    v1.position = {
        xScale = position.X.Scale,
        xOffset = position.X.Offset,
        yScale = position.Y.Scale,
        yOffset = position.Y.Offset,
    }
    v1.rotation = a1.rotation
    v1.scale = a1.scale
    v1.text = a1.text
    v1.zIndex = a1.zIndex
    local v2 = {font = textOverlayStyle.font.Name}
    local fontColor = textOverlayStyle.fontColor
    v2.fontColor = {r = fontColor.R, g = fontColor.G, b = fontColor.B}
    v2.fontSize = textOverlayStyle.fontSize
    v2.textXAlignment = textOverlayStyle.textXAlignment.Name
    v1.textOverlayStyle = v2

    return v1
end

local function encodeStickerOverlay(a1) -- Line: 121
    local v1 = {stickerURI = a1.stickerURI}
    local position = a1.position
    v1.position = {
        xScale = position.X.Scale,
        xOffset = position.X.Offset,
        yScale = position.Y.Scale,
        yOffset = position.Y.Offset,
    }
    v1.stickerSize = a1.stickerSize
    v1.rotation = a1.rotation
    v1.scale = a1.scale
    v1.zIndex = a1.zIndex

    return v1
end

local function encodeVoice(a1) -- Line: 132
    return {text = a1.text, voiceId = a1.voiceId, startTime = a1.startTime}
end

local function decodeUDim2(a1) -- Line: 186
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.xScale) == "number"
        and type(a1.xOffset) == "number"
        and type(a1.yScale) == "number"
        and type(a1.yOffset) == "number" then
        return UDim2.new(a1.xScale, a1.xOffset, a1.yScale, a1.yOffset)
    end

    return nil
end

local function decodeColor3(a1) -- Line: 202
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.r) == "number"
        and type(a1.g) == "number"
        and type(a1.b) == "number" then
        return Color3.new(a1.r, a1.g, a1.b)
    end

    return nil
end

local function safeDecodeEnum(a1, a2) -- Line: 213
    if type(a2) ~= "string" then
        return nil
    end

    local success, err = pcall(function() -- Line: 217; upvalues: a1 (val), a2 (val)
        return a1[a2]
    end)

    if success then
        return err
    end

    return nil
end

local function decodeTextOverlay(a1) -- Line: 223; upvalues: decodeUDim2 (val)
    if type(a1) == "table" and type(a1.textOverlayStyle) == "table" then
        local v1, v2
        local textOverlayStyle_2 = a1.textOverlayStyle
        local v3 = decodeUDim2(a1.position)
        local Font = Enum.Font
        local font = textOverlayStyle_2.font

        if type(font) == "string" then
            local success, err = pcall(function() -- Line: 217; upvalues: Font (val), font (val)
                return Font[font]
            end)
            v1 = if not success then nil else err
        else
            v1 = nil
        end

        local fontColor = textOverlayStyle_2.fontColor
        local v4 = if type(fontColor) ~= "table"
            or type(fontColor.r) ~= "number" or type(fontColor.g) ~= "number" then
            nil
        else
            if type(fontColor.b) == "number" then
                Color3.new(fontColor.r, fontColor.g, fontColor.b)
            else
                nil
        local TextXAlignment = Enum.TextXAlignment
        local textXAlignment = textOverlayStyle_2.textXAlignment

        if type(textXAlignment) == "string" then
            local success_2, err_2 = pcall(function()
                -- Line: 217
                -- upvalues: TextXAlignment (val), textXAlignment (val)
                return TextXAlignment[textXAlignment]
            end)
            v2 = if not success_2 then nil else err_2
        else
            v2 = nil
        end

        if v3 ~= nil and v1 ~= nil and v4 ~= nil and v2 ~= nil then
            if type(a1.rotation) == "number"
                and type(a1.scale) == "number"
                and type(a1.text) == "string"
                and type(a1.zIndex) == "number"
                and type(textOverlayStyle_2.fontSize) == "number" then
                return {
                    position = v3,
                    rotation = a1.rotation,
                    scale = a1.scale,
                    text = a1.text,
                    zIndex = a1.zIndex,
                    textOverlayStyle = {
                        font = v1,
                        fontColor = v4,
                        fontSize = textOverlayStyle_2.fontSize,
                        textXAlignment = v2,
                    },
                }
            end

            return nil
        end

        return nil
    end

    return nil
end

local function decodeStickerOverlay(a1) -- Line: 265; upvalues: decodeUDim2 (val)
    if type(a1) ~= "table" then
        return nil
    end

    local v1 = decodeUDim2(a1.position)

    if v1 == nil then
        return nil
    end

    if a1.stickerURI ~= nil and type(a1.stickerURI) ~= "string" then
        return nil
    end

    if type(a1.stickerSize) == "number"
        and type(a1.rotation) == "number"
        and type(a1.scale) == "number"
        and type(a1.zIndex) == "number" then
        return {
            stickerURI = a1.stickerURI,
            position = v1,
            stickerSize = a1.stickerSize,
            rotation = a1.rotation,
            scale = a1.scale,
            zIndex = a1.zIndex,
        }
    end

    return nil
end

local function decodeTrim(a1) -- Line: 299
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.startTime) == "number" and type(a1.endTime) == "number" then
        return {startTime = a1.startTime, endTime = a1.endTime}
    end

    return nil
end

local function decodeMusic(a1) -- Line: 314
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.assetId) == "number" and type(a1.startTime) == "number" then
        return {assetId = a1.assetId, startTime = a1.startTime}
    end

    return nil
end

local function decodeVoice(a1) -- Line: 329
    if type(a1) ~= "table" then
        return nil
    end

    if type(a1.text) == "string"
        and a1.text ~= ""
        and type(a1.voiceId) == "number"
        and type(a1.startTime) == "number" then
        return {text = a1.text, voiceId = a1.voiceId, startTime = a1.startTime}
    end

    return nil
end

return {
    serialize = function(a1) -- Line: 140; upvalues: encodeTextOverlay (val), FFlagMomentsTTSDraftRestore (val)
        local v1
        local edits = a1.edits
        local v2 = {trim = edits.trim, music = edits.music}

        if edits.text then
            v1 = {}

            for i, j in edits.text do
                table.insert(v1, (encodeTextOverlay(j)))
            end

            v2.text = v1
        end

        if edits.sticker then
            local position, v3
            v1 = {}

            for k, n in edits.sticker do
                v3 = {stickerURI = n.stickerURI}
                position = n.position
                v3.position = {
                    xScale = position.X.Scale,
                    xOffset = position.X.Offset,
                    yScale = position.Y.Scale,
                    yOffset = position.Y.Offset,
                }
                v3.stickerSize = n.stickerSize
                v3.rotation = n.rotation
                v3.scale = n.scale
                v3.zIndex = n.zIndex

                table.insert(v1, v3)
            end

            v2.sticker = v1
        end

        if FFlagMomentsTTSDraftRestore and edits.voice then
            local voice = edits.voice
            v2.voice = {
                text = voice.text,
                voiceId = voice.voiceId,
                startTime = voice.startTime,
            }
        end

        return {
            userId = a1.userId,
            captureRef = {
                localId = a1.captureRef.localId,
                captureType = a1.captureRef.captureType.Name,
            },
            description = a1.description,
            commentsEnabled = a1.commentsEnabled,
            edits = v2,
            lastSaveTime = a1.lastSaveTime,
        }
    end,
    deserialize = function(a1)
        -- Line: 350
        -- upvalues: decodeTrim (val), decodeMusic (val), decodeTextOverlay (val), decodeStickerOverlay (val)
        -- upvalues: FFlagMomentsTTSDraftRestore (val), decodeVoice (val)
        if type(a1) ~= "table" then
            return nil
        end

        local captureRef = a1.captureRef

        if type(captureRef) == "table"
            and type(captureRef.localId) == "string"
            and captureRef.localId ~= "" then
            local v1, v2, v3
            local CaptureType = Enum.CaptureType
            local captureType = captureRef.captureType

            if type(captureType) == "string" then
                local success, err = pcall(function() -- Line: 217; upvalues: CaptureType (val), captureType (val)
                    return CaptureType[captureType]
                end)
                v2 = if not success then nil else err
            else
                v2 = nil
            end

            if v2 == nil then
                return nil
            end

            local edits = a1.edits

            if type(edits) ~= "table" then
                return nil
            end

            local v4 = {}

            if edits.trim ~= nil then
                v3 = decodeTrim(edits.trim)

                if v3 == nil then
                    return nil
                end

                v4.trim = v3
            end

            if edits.music ~= nil then
                v3 = decodeMusic(edits.music)

                if v3 == nil then
                    return nil
                end

                v4.music = v3
            end

            if edits.text ~= nil then
                if type(edits.text) ~= "table" then
                    return nil
                end

                v3 = {}

                for i, j in edits.text do
                    v1 = decodeTextOverlay(j)

                    if v1 == nil then
                        return nil
                    end

                    table.insert(v3, v1)
                end

                v4.text = v3
            end

            if edits.sticker ~= nil then
                if type(edits.sticker) ~= "table" then
                    return nil
                end

                v3 = {}

                for k, n in edits.sticker do
                    v1 = decodeStickerOverlay(n)

                    if v1 == nil then
                        return nil
                    end

                    table.insert(v3, v1)
                end

                v4.sticker = v3
            end

            if FFlagMomentsTTSDraftRestore and edits.voice ~= nil then
                v4.voice = decodeVoice(edits.voice)
            end

            if type(a1.userId) ~= "string" then
                return nil
            end

            if a1.description ~= nil and type(a1.description) ~= "string" then
                return nil
            end

            if a1.commentsEnabled ~= nil and type(a1.commentsEnabled) ~= "boolean" then
                return nil
            end

            if type(a1.lastSaveTime) ~= "number" then
                return nil
            end

            return {
                userId = a1.userId,
                captureRef = {localId = captureRef.localId, captureType = v2},
                description = a1.description,
                commentsEnabled = a1.commentsEnabled,
                edits = v4,
                lastSaveTime = a1.lastSaveTime,
            }
        end

        return nil
    end,
}