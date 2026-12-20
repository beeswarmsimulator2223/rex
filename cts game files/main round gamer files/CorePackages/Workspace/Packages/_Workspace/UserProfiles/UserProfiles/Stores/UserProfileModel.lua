-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserProfiles.UserProfiles.Stores.UserProfileModel
-- Decompile time: 9.46 ms

local Parent = script:FindFirstAncestor("UserProfiles").Parent
local createSignal = (require(Parent.Signals)).createSignal
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableVerifiedBadgeStore = SharedFlags.FFlagEnableVerifiedBadgeStore
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck

return {
    update = function(a1, a2)
        -- Line: 60
        -- upvalues: FFlagEnableVerifiedBadgeStore (val), FFlagEnableBlackbirdCheck (val)
        -- types: a1: table
        if a2 and type(a2) == "table" then
            local names = a2.names

            if names and type(names) == "table" then
                local username = names.username

                if username and type(username) == "string" then
                    a1.names.setUsername(username)
                end

                local displayName = names.displayName

                if displayName and type(displayName) == "string" then
                    a1.names.setDisplayName(displayName)
                end

                local combinedName = names.combinedName

                if combinedName and type(combinedName) == "string" then
                    a1.names.setCombinedName(combinedName)
                end

                local inExperienceCombinedName = names.inExperienceCombinedName

                if inExperienceCombinedName and type(inExperienceCombinedName) == "string" then
                    a1.names.setInExperienceCombinedName(inExperienceCombinedName)
                end

                local platformName = names.platformName

                if platformName and type(platformName) == "string" then
                    a1.names.setPlatformName(platformName)
                end

                local contactName = names.contactName

                if contactName and type(contactName) == "string" then
                    a1.names.setContactName(contactName)
                end

                local alias = names.alias

                if alias and type(alias) == "string" then
                    a1.names.setAlias(alias)
                end
            end

            local platformProfileId = a2.platformProfileId

            if platformProfileId and type(platformProfileId) == "string" then
                a1.setPlatformProfileId(platformProfileId)
            end

            local isVerified = if not FFlagEnableVerifiedBadgeStore then nil else a2.isVerified

            if isVerified ~= nil and type(isVerified) == "boolean" then
                a1.setIsVerified(isVerified)
            end

            local hasRobloxSubscription = if not FFlagEnableBlackbirdCheck then
                nil
            else
                a2.hasRobloxSubscription

            if hasRobloxSubscription ~= nil and type(hasRobloxSubscription) == "boolean" then
                a1.setHasRobloxSubscription(hasRobloxSubscription)
            end
        end
    end,
    create = function(a1)
        -- Line: 113
        -- upvalues: createSignal (val), FFlagEnableVerifiedBadgeStore (val), FFlagEnableBlackbirdCheck (val)
        -- types: a1: string
        local v1, v2
        local v3, v4 = createSignal("")
        local v5, v6 = createSignal("")
        local v7, v8 = createSignal("")
        local v9, v10 = createSignal("")
        local v11, v12 = createSignal("")
        local v13, v14 = createSignal("")
        local v15, v16 = createSignal("")
        local v17, v18 = createSignal("")
        local v19 = nil
        local v20 = nil

        if FFlagEnableVerifiedBadgeStore then
            v1, v2 = createSignal(false)
            v19 = v1
            v20 = v2
        end

        v1 = nil
        v2 = nil

        if FFlagEnableBlackbirdCheck then
            local v21, v22 = createSignal(false)
            v1 = v21
            v2 = v22
        end

        return {
            userId = a1,
            names = {
                getUsername = v3,
                setUsername = v4,
                getDisplayName = v5,
                setDisplayName = v6,
                getCombinedName = v7,
                setCombinedName = v8,
                getInExperienceCombinedName = v9,
                setInExperienceCombinedName = v10,
                getPlatformName = v11,
                setPlatformName = v12,
                getContactName = v13,
                setContactName = v14,
                getAlias = v15,
                setAlias = v16,
            },
            getPlatformProfileId = v17,
            setPlatformProfileId = v18,
            getIsVerified = if not FFlagEnableVerifiedBadgeStore then nil else v19,
            setIsVerified = if not FFlagEnableVerifiedBadgeStore then nil else v20,
            getHasRobloxSubscription = if not FFlagEnableBlackbirdCheck then nil else v1,
            setHasRobloxSubscription = if not FFlagEnableBlackbirdCheck then nil else v2,
        }
    end,
}