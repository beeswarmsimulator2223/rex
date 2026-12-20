-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AssetFavorites.AssetFavorites.Hooks.useAssetFavoriting
-- Decompile time: 7.94 ms

local AssetFavorites = script:FindFirstAncestor("AssetFavorites")
local Cryo = require(AssetFavorites.Parent.Cryo)
local React = require(AssetFavorites.Parent.React)
local StatusCodes = require(AssetFavorites.Parent.Http).StatusCodes
local HttpRequest = require(AssetFavorites.Parent.HttpRequest)
local FFlagLuaAppDefaultHttpRetry = (require(AssetFavorites.Parent.SharedFlags)).FFlagLuaAppDefaultHttpRetry
local useLocalUserId = require(AssetFavorites.Hooks.useLocalUserId)
local GetFavoriteForAsset = require(AssetFavorites.Requests.GetFavoriteForAsset)
local PostFavoriteForAsset = require(AssetFavorites.Requests.PostFavoriteForAsset)
local DeleteFavoriteForAsset = require(AssetFavorites.Requests.DeleteFavoriteForAsset)

require(AssetFavorites.Parent.LuauPolyfill)

local Promise = require(AssetFavorites.Parent.Promise)
local logger = require(AssetFavorites.logger)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useState = React.useState
local useRef = React.useRef
local useMemo = React.useMemo
local u73 = HttpRequest.config({
    requestFunction = HttpRequest.requestFunctions.RequestInternal,
    maxRetryCount = if not FFlagLuaAppDefaultHttpRetry then nil else game:DefineFastInt("UseAssetFavoritingHttpRetryCount", 4),
})

return function(a1)
    -- Line: 32
    -- upvalues: useLocalUserId (val), useState (val), useRef (val), useCallback (val), logger (val), Promise (val)
    -- upvalues: DeleteFavoriteForAsset (val), u73 (val), PostFavoriteForAsset (val), useMemo (val), Cryo (val)
    -- upvalues: useEffect (val), GetFavoriteForAsset (val), StatusCodes (val)
    -- types: a1: table
    local u2 = useLocalUserId()
    local u5, u6 = useState({})
    local u9 = useRef({})
    local v1 = {u2}
    local u14 = useCallback(
        function(a1) -- Line: 42; upvalues: logger (upval), u2 (val); types: a1: number?
            if not a1 then
                return false
            end

            if not (a1 <= 0) and a1 % 1 == 0 then
                if u2 and not (u2 <= 0) then
                    return true
                end

                logger:warning((("validation failed (userId must be a positive int, got %*)"):format(u2)))

                return false
            end

            logger:warning((("validation failed (assetId must be a positive int, got %*)"):format(a1)))

            return false
        end,
        v1
    )
    local v2 = {u5}
    local v3 = useCallback(
        function() -- Line: 62; upvalues: u5 (val)
            return u5
        end,
        v2
    )
    local v4 = {u5}
    local u24 = useCallback(
        function(a1) -- Line: 66; upvalues: u5 (val); types: a1: number
            local v1 = u5[tostring(a1)]

            if v1 ~= nil then
                return v1
            end

            return false
        end,
        v4
    )
    local v5 = {u5}
    local u29 = useCallback(
        function(a1) -- Line: 71; upvalues: u5 (val); types: a1: number
            return u5[tostring(a1)] ~= nil
        end,
        v5
    )
    local u33 = useCallback(
        function(a1) -- Line: 75; upvalues: u9 (val); types: a1: number
            return u9.current[tostring(a1)] ~= nil
        end,
        {}
    )
    local u37 = useCallback(
        function(a1, a2) -- Line: 79; upvalues: u6 (val); types: a1: number, a2: boolean
            u6(function(a1_2) -- Line: 80; upvalues: a1 (val), a2 (val)
                local v1 = table.clone(a1_2)
                v1[(tostring(a1))] = a2

                return v1
            end)
        end,
        {}
    )
    local v6 = {u2, u14, u24}
    local v7 = useCallback(
        function(a1)
            -- Line: 87
            -- upvalues: u14 (val), Promise (upval), u24 (val), u37 (val), DeleteFavoriteForAsset (upval), u73 (upval)
            -- upvalues: u2 (val), PostFavoriteForAsset (upval), logger (upval)
            -- types: a1: number
            if not u14(a1) then
                return Promise.resolve(nil)
            end

            local u10 = u24(a1)
            u37(a1, not u10)

            return ((if not u10 then PostFavoriteForAsset(u73, tostring(u2), (tostring(a1))) else DeleteFavoriteForAsset(u73, tostring(u2), (tostring(a1)))):catch(function(a1_2)
                -- Line: 106
                -- upvalues: u37 (upval), a1 (val), u10 (val), logger (upval)
                u37(a1, u10)
                logger:warning(a1_2.StatusMessage)
            end)):andThenReturn(not u10)
        end,
        v6
    )
    local v8 = {u29, u33, u14}
    local u56 = useMemo(
        function() -- Line: 114; upvalues: Cryo (upval), a1 (val), u14 (val), u29 (val), u33 (val)
            return Cryo.List.filter(
                a1,
                function(a1) -- Line: 115; upvalues: u14 (upval), u29 (upval), u33 (upval); types: a1: number
                    return u14(a1) and not u29(a1) and not u33(a1)
                end
            )
        end,
        Cryo.List.join(a1, v8)
    )
    local v9 = {u56, u2}

    useEffect(
        function()
            -- Line: 120
            -- upvalues: u56 (val), u9 (val), u37 (val), logger (upval), GetFavoriteForAsset (upval), u73 (upval)
            -- upvalues: u2 (val), StatusCodes (upval)
            for i, j in u56 do
                local u12 = tostring(j)
                u9.current[u12] = true

                u37(j, false)
                logger:debug((("fetching initial favorite status for asset %*"):format(j)))

                ;(((GetFavoriteForAsset(u73, tostring(u2), u12)):andThen(function(a1)
                    -- Line: 129
                    -- upvalues: StatusCodes (upval), u37 (upval), j (val)
                    if a1.responseCode == StatusCodes.OK and a1.responseBody then
                        u37(j, true)
                    end
                end)):catch(function(a1) -- Line: 138; upvalues: logger (upval)
                    logger:warning(a1.StatusMessage)
                end)):finally(function() -- Line: 141; upvalues: u9 (upval), u12 (val)
                    u9.current[u12] = nil
                end)
            end
        end,
        v9
    )

    return {getAll = v3, getByAssetId = u24, toggleFavorite = v7, isLoading = u33}
end