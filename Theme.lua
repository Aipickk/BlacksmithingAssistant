local addonName, ns = ...

----------------------------------------------------------------------
-- Look of the window: "Fonderie" (foundry).
--
-- Colours, the window art (Media\Art: charcoal iron with an ember glow
-- rising from below, a faint anvil and drifting sparks; Media\Frame: iron
-- edge with rivets and a thin ember line) and two bundled fonts (SIL Open
-- Font License, see Media\Fonts). If a font can't be loaded, the game's
-- font is kept.
----------------------------------------------------------------------

local MEDIA = "Interface\\AddOns\\" .. addonName .. "\\Media\\"

ns.THEME = {
    name = "Fonderie",
    art = MEDIA .. "Art",
    frame = MEDIA .. "Frame",
    titleFont = MEDIA .. "Fonts\\Metamorphous-Regular.ttf",
    bodyFont = MEDIA .. "Fonts\\ZillaSlab-Medium.ttf",
    titleScale = 1.0,
    bodyScale = 1.0,
    colors = {
        bg = { 0.08, 0.07, 0.07, 1.0 },
        border = { 0.36, 0.35, 0.34, 1.0 },
        header = { 0.0, 0.0, 0.0, 0 },
        card = { 0.0, 0.0, 0.0, 0.42 },
        cardBorder = { 0.33, 0.29, 0.26, 1.0 },
        banner = { 0.90, 0.45, 0.12, 0.18 },
        gold = { 1.0, 0.72, 0.36, 1.0 },
        sand = { 1.0, 0.72, 0.36, 1.0 },
        text = { 0.95, 0.93, 0.90, 1.0 },
        muted = { 0.72, 0.68, 0.64, 1.0 },
        green = { 0.55, 0.88, 0.50, 1.0 },
        red = { 1.0, 0.45, 0.38, 1.0 },
        barBg = { 0.04, 0.03, 0.03, 1.0 },
        skillBar = { 0.93, 0.47, 0.13, 1.0 },
        goalBar = { 0.93, 0.47, 0.13, 1.0 },
        goalDone = { 0.55, 0.88, 0.50, 1.0 },
        tabOn = { 0.34, 0.20, 0.11, 1.0 },
        tabOff = { 0.0, 0.0, 0.0, 0.35 },
        menu = { 0.10, 0.08, 0.07, 0.98 },
        rowHover = { 0.93, 0.47, 0.13, 0.12 },
    },
}

-- Game font objects that become the title font; every other one
-- becomes the body font. Sizes follow the game's font objects.
local TITLE = {
    GameFontNormalHuge = true, GameFontNormalLarge = true, GameFontHighlightLarge = true,
    GameFontNormal = true, GameFontNormalSmall = true,
}

-- A font file the game has not loaded yet can leave a FontString blank, and
-- the game does not draw it again while its text stays the same (seen in
-- game on 1 December 2026: the step page stayed empty). So both fonts are
-- loaded as soon as the addon loads, and every themed FontString is drawn
-- again a few times after login.
local themed = setmetatable({}, { __mode = "k" })

local preload = CreateFrame("Frame", nil, UIParent)
preload:SetSize(1, 1)
preload:SetPoint("TOPLEFT", UIParent, "BOTTOMRIGHT", 100, -100)
preload:SetAlpha(0)
for _, path in ipairs({ ns.THEME.titleFont, ns.THEME.bodyFont }) do
    for _, size in ipairs({ 10, 12, 13, 14, 16, 18 }) do
        local fs = preload:CreateFontString(nil, "OVERLAY")
        pcall(fs.SetFont, fs, path, size, "")
        fs:SetText("Aa\195\169\195\160 0123")
    end
end

-- Draws a themed FontString again. Seen in game on 2 December 2026: some
-- wrapped texts placed only once (step source, next step, credits) stayed
-- blank although their text was set. So the font is set at another size
-- and back (new glyphs), the text is set again, and the anchors are placed
-- again so the game lays the text out anew.
local function Redraw(fs)
    local font = themed[fs]
    if not font then
        return
    end
    pcall(fs.SetFont, fs, font[1], font[2] + 1, font[3])
    pcall(fs.SetFont, fs, font[1], font[2], font[3])
    local text = fs:GetText()
    if text and text ~= "" then
        fs:SetText(" ")
        fs:SetText(text)
    end
    if fs.GetNumPoints and fs.GetPoint and fs.ClearAllPoints then
        local points = {}
        for i = 1, fs:GetNumPoints() or 0 do
            points[#points + 1] = { fs:GetPoint(i) }
        end
        if #points > 0 then
            fs:ClearAllPoints()
            for _, pt in ipairs(points) do
                fs:SetPoint(unpack(pt))
            end
        end
    end
end

-- Redraws one FontString (used by the pages each time they set a text).
function ns.RedrawText(fs)
    Redraw(fs)
end

function ns.RedrawFonts()
    for fs in pairs(themed) do
        Redraw(fs)
    end
end

local redrawFrame = CreateFrame("Frame")
redrawFrame:RegisterEvent("PLAYER_LOGIN")
redrawFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
redrawFrame:SetScript("OnEvent", function()
    if C_Timer and C_Timer.After then
        for _, delay in ipairs({ 0.5, 2, 5 }) do
            C_Timer.After(delay, ns.RedrawFonts)
        end
    end
end)

function ns.ThemeFont(fs, template)
    if not (fs and fs.GetFont and fs.SetFont) then
        return
    end
    local _, size, flags = fs:GetFont()
    if not size then
        return
    end
    local theme = ns.THEME
    local isTitle = TITLE[template]
    local path = isTitle and theme.titleFont or theme.bodyFont
    local scale = isTitle and theme.titleScale or theme.bodyScale
    local newSize = math.floor(size * scale + 0.5)
    local ok, done = pcall(fs.SetFont, fs, path, newSize, flags or "")
    if not ok or done == false then
        if template then
            fs:SetFontObject(template)
        end
    else
        themed[fs] = { path, newSize, flags or "" }
    end
end

local decorated = setmetatable({}, { __mode = "k" })

-- Puts the window art behind the content and the border over it.
function ns.ThemeDecorate(frame)
    if not frame or decorated[frame] then
        return
    end
    decorated[frame] = true
    if frame.SetBackdropColor then
        frame:SetBackdropColor(0, 0, 0, 0)
        frame:SetBackdropBorderColor(0, 0, 0, 0)
    end
    local art = frame:CreateTexture(nil, "BACKGROUND", nil, -7)
    art:SetAllPoints()
    art:SetTexture(ns.THEME.art)
    local holder = CreateFrame("Frame", nil, frame)
    holder:SetAllPoints()
    holder:SetFrameLevel((frame:GetFrameLevel() or 1) + 40)
    if holder.EnableMouse then
        holder:EnableMouse(false)
    end
    local border = holder:CreateTexture(nil, "OVERLAY")
    border:SetAllPoints()
    border:SetTexture(ns.THEME.frame)
end
