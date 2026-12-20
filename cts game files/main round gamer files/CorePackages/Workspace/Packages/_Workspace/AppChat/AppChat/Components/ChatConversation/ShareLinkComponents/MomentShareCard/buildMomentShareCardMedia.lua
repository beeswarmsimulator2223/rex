-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ShareLinkComponents.MomentShareCard.buildMomentShareCardMedia
-- Decompile time: 4.59 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local HttpService = game:GetService("HttpService")
local Foundation = require(Parent.Foundation)
local getRbxThumb = Foundation.Utility.getRbxThumb
local ThumbnailType = Foundation.Enums.ThumbnailType

local function getMediaContentUri(a1, a2, a3) -- Line: 23; upvalues: AppChat (val); types: a1: number, a3: string?
    local v1 = ("rbxassetid://%*"):format(a1)

    if a2 == Enum.CaptureType.Video and a3 ~= nil then
        if require(AppChat.Flags.FFlagAppChatMomentShareCardPermissionContextFix)
            and game.GameId == 0 then
            return (("%*&accessContext=%*"):format(v1, a3))
        end

        return (("%*&accessContext=%*&permissionContext=ignoreUniverse"):format(v1, a3))
    end

    return v1
end

return function(a1)
    -- Line: 38
    -- upvalues: HttpService (val), getRbxThumb (val), ThumbnailType (val), AppChat (val)
    -- types: a1: table
    local assetId = a1.assetId
    local captureType = a1.captureType

    if assetId ~= nil and captureType ~= nil then
        local v1
        local assetAccessContext = a1.assetAccessContext
        local v2 = if assetAccessContext == nil then
            nil
        else
            if assetAccessContext == "" then nil else HttpService:UrlEncode(assetAccessContext)

        if not (assetId > 0) then
            v1 = nil
        else
            v1 = Content.fromUri(if v2 == nil then getRbxThumb(ThumbnailType.Asset, assetId) else ("%*&accessContext=%*"):format(getRbxThumb(ThumbnailType.Asset, assetId), v2))
        end

        local v3 = {}
        local fromUri_2 = Content.fromUri
        local v4 = ("rbxassetid://%*"):format(assetId)
        v3.content = fromUri_2(if captureType ~= Enum.CaptureType.Video then v4 else if v2 ~= nil then if not require(AppChat.Flags.FFlagAppChatMomentShareCardPermissionContextFix) then ("%*&accessContext=%*&permissionContext=ignoreUniverse"):format(v4, v2) else if game.GameId ~= 0 then ("%*&accessContext=%*&permissionContext=ignoreUniverse"):format(v4, v2) else ("%*&accessContext=%*"):format(v4, v2) else v4)
        v3.posterContent = v1
        v3.captureType = captureType

        return v3
    end

    return nil
end