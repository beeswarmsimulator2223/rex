-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Analytics
-- Decompile time: 1.31 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local dependencies = require(PYMKCarousel.dependencies)
local Context = dependencies.SocialLibraries.Context
local PYMKCarouselAnalyticsContext = require(script.PYMKCarouselAnalyticsContext)
local setupFireEvent = require(script.setupFireEvent)
local useAnalytics = require(script.useAnalytics)
local useUserSeenEvent = require(script.useUserSeenEvent)
local useUserSeenCollectionEvent = require(script.useUserSeenCollectionEvent)
local getFFlagPYMKAddFriendsEntry = dependencies.getFFlagPYMKAddFriendsEntry

return {
    setupFireEvent = setupFireEvent,
    Context = PYMKCarouselAnalyticsContext,
    connect = Context.getConnect(PYMKCarouselAnalyticsContext),
    with = Context.getWith(PYMKCarouselAnalyticsContext),
    EventNames = require(script.EventNames),
    BtnValues = if not getFFlagPYMKAddFriendsEntry() then nil else require(script.BtnValues),
    useAnalytics = useAnalytics,
    useUserSeenEvent = useUserSeenEvent,
    useUserSeenCollectionEvent = useUserSeenCollectionEvent,
}