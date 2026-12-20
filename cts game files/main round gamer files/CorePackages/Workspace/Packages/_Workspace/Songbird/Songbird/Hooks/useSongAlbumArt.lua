-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Hooks.useSongAlbumArt
-- Decompile time: 2.91 ms

local Songbird = script:FindFirstAncestor("Songbird")
local React = require(Songbird.Parent.React)
local ReactUtils = require(Songbird.Parent.ReactUtils)
local tryLoadRbxthumbAsync = require(Songbird.Common.tryLoadRbxthumbAsync)
local useAsync = ReactUtils.useAsync
local useMemo = React.useMemo
local u20 = {
    "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_blue.png",
    "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_green.png",
    "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_magenta.png",
    "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_orange.png",
    "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_pink.png",
    "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_purple.png",
    "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_turquoise.png",
    "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_yellow.png",
}
local u29 = {}
u29.Icon = Vector2.new(420, 420)
u29.Masthead = Vector2.new(1440, 456)

local function getFallbackMusicThumbnail(a1) -- Line: 35; upvalues: u20 (val)
    if a1 then
        local v1 = if typeof(a1) ~= "string" then a1 else tonumber((a1:match("(%d+)$")))

        if v1 then
            return u20[v1 % #u20 + 1]
        end
    end

    return "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_gray.png"
end

return function(a1, a2)
    -- Line: 58
    -- upvalues: useMemo (val), u20 (val), useAsync (val), u29 (val), tryLoadRbxthumbAsync (val)
    -- types: a2: string?
    local u2 = a2 or "Icon"
    local v1 = {a1}
    local u7 = useMemo(
        function() -- Line: 61; upvalues: a1 (val), u20 (upval)
            if a1 then
                local v1 = if typeof(a1) ~= "string" then a1 else tonumber((a1:match("(%d+)$")))

                if v1 then
                    return u20[v1 % #u20 + 1]
                end
            end

            return "rbxasset://textures/ui/LuaApp/graphic/album_art_fallback_gray.png"
        end,
        v1
    )
    local v2 = {u2, a1}
    local u13 = useAsync(
        function() -- Line: 65; upvalues: a1 (val), u29 (upval), u2 (val), tryLoadRbxthumbAsync (upval)
            if a1 then
                local v1 = u29[u2]
                local v2 = ("rbxthumb://type=Asset&id=%*&w=%*&h=%*"):format(a1, v1.X, v1.Y)

                if pcall(tryLoadRbxthumbAsync, v2) then
                    return v2
                end
            end

            return nil
        end,
        v2
    )
    local v3 = {u13, u7}

    return {
        status = u13.status,
        value = useMemo(
            function() -- Line: 79; upvalues: u13 (val), u7 (val)
                if u13.status == "ok" and u13.value then
                    return u13.value
                end

                return u7
            end,
            v3
        ),
    }
end