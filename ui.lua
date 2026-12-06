--[[
    Requiem UI — 1:1 recreation of the menu from the reference screenshot.

    Every number in this file is in SCREENSHOT PIXELS, measured from a
    2556x1179 (@3x) capture. A UIScale on each root element converts them,
    so the UI has the same size relative to the screen on any device
    (on the reference phone the scale is exactly 1/3 -> 1:1).

    Images (logo, sidebar icons, checkbox, chevron) are cropped straight
    out of the screenshot and loaded from this repo's /assets folder.

    loadstring(game:HttpGet("https://raw.githubusercontent.com/keno162/Requiem/claude/amazing-brahmagupta-koqyzj/ui.lua"))()
]]

local REPO   = "https://raw.githubusercontent.com/keno162/Requiem/"
local BRANCH = getgenv and getgenv().RequiemBranch or "claude/amazing-brahmagupta-koqyzj"
local BASE   = REPO .. BRANCH .. "/assets/"

local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Stats            = game:GetService("Stats")
local CoreGui          = game:GetService("CoreGui")

local REF_W, REF_H = 2556, 1179

---------------------------------------------------------------- assets
local cacheDir = "requiem_assets"
local function asset(path)
    local ok, id = pcall(function()
        if not (writefile and (getcustomasset or getsynasset)) then error("no fs") end
        if isfolder and not isfolder(cacheDir) then makefolder(cacheDir) end
        for _, sub in ipairs({ "/icons", "/fonts" }) do
            if isfolder and not isfolder(cacheDir .. sub) then makefolder(cacheDir .. sub) end
        end
        local file = cacheDir .. "/" .. path
        if not (isfile and isfile(file)) then
            writefile(file, game:HttpGet(BASE .. path))
        end
        return (getcustomasset or getsynasset)(file)
    end)
    return ok and id or ""
end

local IMG = {
    logo     = asset("logo.png"),
    logoHD   = asset("logo_hd.png"),
    check    = asset("checkbox_on.png"),
    chevron  = asset("chevron.png"),
}
local TAB_ICONS = { "combat", "aim", "link", "player", "radar", "visuals", "misc", "grab" }
for _, n in ipairs(TAB_ICONS) do IMG[n] = asset("icons/" .. n .. ".png") end

---------------------------------------------------------------- helpers
-- ProggyClean (assets/fonts/ProggyClean.ttf) registered as a custom font family.
-- Falls back to Roblox's built-in monospace font if the executor can't load it.
local function loadProggy()
    local ok, font = pcall(function()
        local ttfId = asset("fonts/ProggyClean.ttf")
        assert(ttfId ~= "", "font download failed")
        local json = cacheDir .. "/fonts/Proggy.json"
        writefile(json, game:GetService("HttpService"):JSONEncode({
            name = "Proggy",
            faces = { { name = "Regular", weight = 400, style = "normal", assetId = ttfId } },
        }))
        return Font.new((getcustomasset or getsynasset)(json), Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    end)
    return ok and font or Font.fromEnum(Enum.Font.Code)
end
local FONT = loadProggy()
-- Proggy is a 16px-grid pixel font: these sizes keep the original's text widths/heights
local BODY, TITLE, BAR = 24, 16, 40 -- text sizes (ref px)
local ROW_H = 30                     -- every row element is centred in a box this tall
local TweenService = game:GetService("TweenService")

local function new(class, props, children)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do
        if k ~= "Parent" then o[k] = v end
    end
    for _, c in ipairs(children or {}) do c.Parent = o end
    if props and props.Parent then o.Parent = props.Parent end
    return o
end
local function rgb(r, g, b) return Color3.fromRGB(r, g or r, b or r) end
local function corner(r) return new("UICorner", { CornerRadius = UDim.new(0, r) }) end

local function text(parent, str, size, x, cy, alignX, w, color)
    -- (x, cy) = left/right edge and vertical centre of the glyphs in ref pixels
    return new("TextLabel", {
        Parent = parent,
        BackgroundTransparency = 1,
        FontFace = FONT,
        Text = str,
        TextSize = size,
        TextColor3 = color or rgb(255),
        TextXAlignment = alignX or Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        AnchorPoint = Vector2.new(alignX == Enum.TextXAlignment.Right and 1
            or alignX == Enum.TextXAlignment.Center and 0.5 or 0, 0.5),
        -- same centre line as every control in the row (checkbox, chevron, keybind)
        Position = UDim2.fromOffset(x, cy),
        Size = UDim2.fromOffset(w or 300, math.max(ROW_H, size + 4)),
    })
end

local function scaler(obj)
    local s = new("UIScale", { Parent = obj })
    local cam = workspace.CurrentCamera
    local function upd() s.Scale = cam.ViewportSize.Y / REF_H end
    upd()
    cam:GetPropertyChangedSignal("ViewportSize"):Connect(upd)
    return s
end

local function draggable(handle, target)
    local dragging, startPos, startInput
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, startInput, startPos = true, i.Position, target.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            local d = i.Position - startInput
            target.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
end

---------------------------------------------------------------- root
local parentGui = (gethui and gethui()) or CoreGui
local old = parentGui:FindFirstChild("Requiem")
if old then old:Destroy() end

local gui = new("ScreenGui", {
    Name = "Requiem",
    IgnoreGuiInset = true,
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 999,
    Parent = parentGui,
})

---------------------------------------------------------------- watermark bar
-- 710x80 @ (923,199), centred horizontally on the screen
local bar = new("Frame", {
    Parent = gui,
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.fromScale(0.5, 199 / REF_H),
    Size = UDim2.fromOffset(710, 80),
    BackgroundColor3 = rgb(28, 28, 29),
    BorderSizePixel = 0,
}, { corner(16) })
scaler(bar)
new("ImageLabel", {
    Parent = bar, BackgroundTransparency = 1, Image = IMG.logo,
    Position = UDim2.fromOffset(11, 18), Size = UDim2.fromOffset(71, 45),
})
local barText = text(bar, "Elisium | V3 | Delta | 27 ms | 60 FPS", BAR, 91, 39, nil, 0)
barText.AutomaticSize = Enum.AutomaticSize.X
barText.TextWrapped = false
local barScale = bar:FindFirstChildOfClass("UIScale")
local function fitBar()
    -- TextBounds is in real screen pixels, so undo the UIScale
    local w = barText.TextBounds.X / math.max(barScale.Scale, 1e-3)
    bar.Size = UDim2.fromOffset(91 + w + 32, 80)
end
barText:GetPropertyChangedSignal("TextBounds"):Connect(fitBar)
barScale:GetPropertyChangedSignal("Scale"):Connect(fitBar)
task.defer(fitBar)

do -- live ping / fps
    local frames, last = 0, os.clock()
    RunService.RenderStepped:Connect(function()
        frames += 1
        local now = os.clock()
        if now - last >= 1 then
            local fps = math.floor(frames / (now - last) + 0.5)
            frames, last = 0, now
            local ping = 0
            pcall(function() ping = math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5) end)
            barText.Text = ("Elisium | V3 | Delta | %d ms | %d FPS"):format(ping, fps)
        end
    end)
end

---------------------------------------------------------------- main window
-- 859x745 @ (827,317)
local W, H = 859, 745
local main = new("Frame", {
    Parent = gui,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale((827 + W / 2) / REF_W, (317 + H / 2) / REF_H),
    Size = UDim2.fromOffset(W, H),
    BackgroundColor3 = rgb(26, 26, 27),
    BorderSizePixel = 0,
}, { corner(10) })
scaler(main)

-- sidebar (123 wide, full height)
local sidebar = new("Frame", {
    Parent = main, Size = UDim2.fromOffset(123, H),
    BackgroundColor3 = rgb(67, 62, 62), BorderSizePixel = 0,
}, { corner(10) })
new("Frame", { -- square off the right side of the sidebar
    Parent = sidebar, Position = UDim2.fromOffset(113, 0), Size = UDim2.fromOffset(10, H),
    BackgroundColor3 = rgb(67, 62, 62), BorderSizePixel = 0,
})
local dragZone = new("Frame", {
    Parent = sidebar, BackgroundTransparency = 1, Size = UDim2.fromOffset(123, 89), ZIndex = 5,
})
draggable(dragZone, main)

new("ImageLabel", { -- logo
    Parent = sidebar, BackgroundTransparency = 1, Image = IMG.logo,
    Position = UDim2.fromOffset(24, 15), Size = UDim2.fromOffset(71, 45),
})
new("Frame", { -- divider
    Parent = sidebar, Position = UDim2.fromOffset(40, 82), Size = UDim2.fromOffset(44, 4),
    BackgroundColor3 = rgb(137, 135, 135), BorderSizePixel = 0,
}, { corner(2) })

-- content area (728x732 @ 123,9)
local content = new("Frame", {
    Parent = main, Position = UDim2.fromOffset(123, 9), Size = UDim2.fromOffset(728, 732),
    BackgroundColor3 = rgb(14), BorderSizePixel = 0, ClipsDescendants = true,
}, { corner(8) })
new("Frame", { -- flat left edge against sidebar
    Parent = content, Size = UDim2.fromOffset(10, 732), BackgroundColor3 = rgb(14), BorderSizePixel = 0,
})
new("ImageLabel", { -- big faded logo watermark
    Parent = content, BackgroundTransparency = 1, Image = IMG.logoHD, ImageTransparency = 0.927,
    Position = UDim2.fromOffset(-154, -20), Size = UDim2.fromOffset(920, 583),
})

---------------------------------------------------------------- tabs
-- icon list scrolls (swipe up/down) below the divider
local LIST_Y = 89
local tabList = new("ScrollingFrame", {
    Parent = sidebar, BackgroundTransparency = 1, BorderSizePixel = 0,
    Position = UDim2.fromOffset(0, LIST_Y), Size = UDim2.fromOffset(123, H - LIST_Y),
    CanvasSize = UDim2.fromOffset(0, (93 - LIST_Y) + 84 * #TAB_ICONS + 12),
    ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.Y,
    ElasticBehavior = Enum.ElasticBehavior.Always, ScrollingEnabled = true,
})

local pages, tabButtons = {}, {}
local current = 1
local selector = new("Frame", {
    Parent = tabList, Position = UDim2.fromOffset(26, 93 - LIST_Y), Size = UDim2.fromOffset(72, 72),
    BackgroundColor3 = rgb(95, 91, 91), BorderSizePixel = 0,
}, { corner(14) })

local EASE = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local FADE = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local function tween(o, info, props) local t = TweenService:Create(o, info, props); t:Play(); return t end

local function selectTab(i)
    if i == current then return end
    local dir = i > current and 1 or -1
    local prev = pages[current]
    current = i
    tween(selector, EASE, { Position = UDim2.fromOffset(26, 93 - LIST_Y + 84 * (i - 1)) })
    for j, b in ipairs(tabButtons) do
        tween(b, FADE, { ImageTransparency = j == i and 0 or 0.15 })
    end
    -- old page slides out + fades, new page slides in + fades
    tween(prev, FADE, { GroupTransparency = 1, Position = UDim2.fromOffset(0, -24 * dir) }).Completed:Connect(function()
        if pages[current] ~= prev then prev.Visible = false end
    end)
    local nextPage = pages[i]
    nextPage.Position = UDim2.fromOffset(0, 24 * dir)
    nextPage.GroupTransparency = 1
    nextPage.Visible = true
    tween(nextPage, EASE, { GroupTransparency = 0, Position = UDim2.fromOffset(0, 0) })
end

for i, name in ipairs(TAB_ICONS) do
    local cy = 129 + 84 * (i - 1) - LIST_Y
    local btn = new("ImageButton", {
        Parent = tabList, BackgroundTransparency = 1, Image = IMG[name], ZIndex = 2,
        ImageTransparency = i == 1 and 0 or 0.15,
        Position = UDim2.fromOffset(61 - 24, cy - 24), Size = UDim2.fromOffset(48, 48),
    })
    tabButtons[i] = btn
    pages[i] = new("CanvasGroup", {
        Parent = content, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
        Visible = i == 1, ZIndex = 2, GroupTransparency = 0,
    })
    btn.Activated:Connect(function() selectTab(i) end)
end

---------------------------------------------------------------- widgets
-- page coords: content-relative; panels measured from the screenshot
local LEFT_X, RIGHT_X, PANEL_W = 9, 373, 355

local function panel(page, x, y, h)
    local p = new("Frame", {
        Parent = page, Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(PANEL_W, h),
        BackgroundColor3 = rgb(14), BorderSizePixel = 0,
    }, { corner(6), new("UIStroke", { Color = rgb(19), Thickness = 2 }) })
    -- drag-handle dots (2x3)
    for c = 0, 1 do
        for r = 0, 2 do
            new("Frame", {
                Parent = p, BorderSizePixel = 0, BackgroundColor3 = rgb(151),
                Position = UDim2.fromOffset(338 + c * 3, 12 + r * 3), Size = UDim2.fromOffset(2, 2),
            })
        end
    end
    return p
end

local function title(p, str, cx, capTop, color)
    text(p, str, TITLE, cx, capTop + 5, Enum.TextXAlignment.Center, 200, color)
end

-- feature state, readable from other scripts: getgenv().Requiem.Flags["anti aim"] etc.
local Flags = {}
if getgenv then getgenv().Requiem = { Flags = Flags } end

local function checkbox(p, x, cy, state, flag, cb)
    local box = new("ImageButton", {
        Parent = p, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(x, cy), Size = UDim2.fromOffset(22, 22),
        BackgroundColor3 = rgb(11), BorderSizePixel = 0, AutoButtonColor = false,
        Image = state and IMG.check or "", ImageTransparency = 0,
    }, { corner(4) })
    local grad = new("UIGradient", {
        Parent = box, Rotation = 90, Color = ColorSequence.new(rgb(14), rgb(10)),
    })
    local function set(v)
        state = v
        box.Image = v and IMG.check or ""
        box.BackgroundTransparency = v and 1 or 0
        grad.Enabled = not v
        if flag then Flags[flag] = v end
        if cb then cb(v) end
    end
    set(state)
    -- the box is only 22 ref px (~7pt on a phone), so the whole checkbox + label
    -- area is the tap target, like the original
    local hit = new("TextButton", {
        Parent = p, BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 5,
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(0, cy), Size = UDim2.fromOffset(180, 44),
    })
    hit.Activated:Connect(function() set(not state) end)
    box.Activated:Connect(function() set(not state) end)
    return box
end

local function keybind(p, rightX, cy)
    local lbl = text(p, "None", BODY, rightX, cy, Enum.TextXAlignment.Right, 120, rgb(200))
    local btn = new("TextButton", {
        Parent = lbl, BackgroundTransparency = 1, Text = "", Size = UDim2.fromScale(1, 1),
    })
    local waiting = false
    btn.MouseButton1Click:Connect(function()
        waiting = true
        lbl.Text = "..."
    end)
    UserInputService.InputBegan:Connect(function(i)
        if not waiting then return end
        if i.UserInputType == Enum.UserInputType.Keyboard then
            waiting = false
            lbl.Text = i.KeyCode == Enum.KeyCode.Escape and "None" or i.KeyCode.Name
        end
    end)
    return lbl
end

-- simple feature row: [ ] enable ............ None
local function featureRow(p, cy, label, flag)
    checkbox(p, 10, cy, false, flag)
    text(p, label or "enable", BODY, 43, cy)
    keybind(p, 310, cy)
end

local function slider(p, cy, frac, fmt, min, max, onChange)
    local TX, TW, TH, THUMB = 11, 338, 8, 15
    local track = new("Frame", {
        Parent = p, Position = UDim2.fromOffset(TX, cy - TH / 2), Size = UDim2.fromOffset(TW, TH),
        BackgroundTransparency = 1,
    })
    local fill = new("Frame", {
        Parent = track, BackgroundColor3 = rgb(255), BorderSizePixel = 0, Size = UDim2.fromOffset(0, TH),
    }, {
        corner(4),
        new("UIGradient", { Rotation = 90, Color = ColorSequence.new(rgb(242), rgb(165)) }),
        new("UIStroke", { Color = rgb(26), Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }),
    })
    local thumb = new("Frame", {
        Parent = track, AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = rgb(255), BorderSizePixel = 0,
        Size = UDim2.fromOffset(THUMB, THUMB), ZIndex = 3,
    }, {
        new("UICorner", { CornerRadius = UDim.new(1, 0) }),
        new("UIGradient", { Rotation = 0, Color = ColorSequence.new(rgb(235), rgb(187)) }),
    })
    local function set(f)
        frac = math.clamp(f, 0, 1)
        local cx = THUMB / 2 + frac * (TW - THUMB)
        fill.Size = UDim2.fromOffset(cx, TH)
        thumb.Position = UDim2.fromOffset(cx, TH / 2)
        if onChange then onChange(min + (max - min) * frac) end
    end
    local hit = new("TextButton", {
        Parent = track, BackgroundTransparency = 1, Text = "",
        Position = UDim2.fromOffset(0, -10), Size = UDim2.new(1, 0, 1, 20), ZIndex = 4,
    })
    local sliding = false
    local function fromInput(i)
        local rel = (i.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X
        set(rel)
    end
    hit.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            sliding = true; fromInput(i)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if sliding and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            fromInput(i)
        end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            sliding = false
        end
    end)
    set(frac)
    return set
end

local function valueSlider(p, labelCy, label, valueText, frac, min, max, fmt)
    text(p, label, BODY, 11, labelCy)
    local val = text(p, valueText, BODY, 342, labelCy, Enum.TextXAlignment.Right, 150)
    local first = true
    slider(p, labelCy + 26, frac, fmt, min, max, function(v)
        if first then first = false return end -- keep the screenshot's initial text
        val.Text = fmt(v)
    end)
end

local openDropdown -- only one list open at a time
local DROP = TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

local function dropdown(p, cy, options, idx, onChange)
    local OPT_H, X, Wd = 34, 11, 333
    local lbl = text(p, options[idx], BODY, 21, cy)
    local chev = new("ImageLabel", {
        Parent = p, BackgroundTransparency = 1, Image = IMG.chevron,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromOffset(325.5, cy), Size = UDim2.fromOffset(19, 15),
    })
    local btn = new("TextButton", {
        Parent = p, BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
        AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromOffset(X, cy), Size = UDim2.fromOffset(Wd, ROW_H),
    })

    -- the actual list, drops down under the header and floats over the rows below
    local list = new("Frame", {
        Parent = p, ZIndex = 20, ClipsDescendants = true, Visible = false,
        Position = UDim2.fromOffset(X, cy + ROW_H / 2 + 2), Size = UDim2.fromOffset(Wd, 0),
        BackgroundColor3 = rgb(20), BorderSizePixel = 0,
    }, { corner(6), new("UIStroke", { Color = rgb(34), Thickness = 2 }) })

    local optLabels = {}
    local api = {}
    api.hitAreas = { list, btn }
    local isOpen = false

    local function refresh()
        for i, l in ipairs(optLabels) do
            l.TextColor3 = i == idx and rgb(255) or rgb(150)
        end
    end

    function api.close()
        if not isOpen then return end
        isOpen = false
        if openDropdown == api then openDropdown = nil end
        tween(chev, DROP, { Rotation = 0 })
        tween(list, DROP, { Size = UDim2.fromOffset(Wd, 0) }).Completed:Connect(function()
            if not isOpen then list.Visible = false end
        end)
    end
    function api.open()
        if openDropdown and openDropdown ~= api then openDropdown.close() end
        openDropdown = api
        isOpen = true
        list.Visible = true
        refresh()
        tween(chev, DROP, { Rotation = 180 })
        tween(list, DROP, { Size = UDim2.fromOffset(Wd, #options * OPT_H + 8) })
    end

    for i, opt in ipairs(options) do
        local row = new("TextButton", {
            Parent = list, ZIndex = 21, AutoButtonColor = false, Text = "",
            Position = UDim2.fromOffset(4, 4 + (i - 1) * OPT_H), Size = UDim2.fromOffset(Wd - 8, OPT_H),
            BackgroundColor3 = rgb(32), BackgroundTransparency = 1, BorderSizePixel = 0,
        }, { corner(4) })
        local l = text(row, opt, BODY, 10, OPT_H / 2, nil, Wd - 28)
        l.ZIndex = 22
        optLabels[i] = l
        row.MouseEnter:Connect(function() tween(row, FADE, { BackgroundTransparency = 0 }) end)
        row.MouseLeave:Connect(function() tween(row, FADE, { BackgroundTransparency = 1 }) end)
        row.Activated:Connect(function()
            idx = i
            lbl.Text = opt
            refresh()
            api.close()
            if onChange then onChange(opt) end
        end)
    end

    btn.Activated:Connect(function()
        if isOpen then api.close() else api.open() end
    end)
    return api
end

-- tapping anywhere outside an open list closes it
UserInputService.InputBegan:Connect(function(i)
    if not openDropdown then return end
    if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
    local dd = openDropdown
    task.defer(function() -- let the list's own buttons handle the tap first
        if openDropdown == dd then
            -- input coords exclude the top bar inset; our ScreenGui ignores it
            local pos = Vector2.new(i.Position.X, i.Position.Y) + Vector2.new(0, game:GetService("GuiService"):GetGuiInset().Y)
            local hit = false
            for _, g in ipairs(dd.hitAreas) do
                local a, z = g.AbsolutePosition, g.AbsoluteSize
                if pos.X >= a.X and pos.X <= a.X + z.X and pos.Y >= a.Y and pos.Y <= a.Y + z.Y then hit = true break end
            end
            if not hit then dd.close() end
        end
    end)
end)

---------------------------------------------------------------- combat page
local combat = pages[1]
local deg = utf8.char(176)

-- left column
do
    local p = panel(combat, LEFT_X, 0, 72)          -- silent aim / aimbot
    title(p, "silent aim", 83, 13)
    title(p, "aimbot", 241, 13, rgb(183))
    featureRow(p, 51, nil, "silent aim")
end
do
    local p = panel(combat, LEFT_X, 83, 69)         -- triggerbot
    title(p, "triggerbot", 164, 13)
    featureRow(p, 48, nil, "triggerbot")
end
do
    local p = panel(combat, LEFT_X, 162, 69)        -- flickbot
    title(p, "flickbot", 164, 13)
    featureRow(p, 47, "enabled", "flickbot")
end

-- right column
do
    local p = panel(combat, RIGHT_X, 0, 69)         -- auto katana block
    title(p, "auto katana block", 165, 13)
    checkbox(p, 10, 47, false, "auto katana block")
    text(p, "enable", BODY, 43, 47)
end
do
    local p = panel(combat, RIGHT_X, 78, 69)        -- ragebot
    title(p, "ragebot", 165, 13)
    featureRow(p, 47, nil, "ragebot")
end
do
    local p = panel(combat, RIGHT_X, 157, 75)       -- translocate
    title(p, "translocate", 163, 13)
    featureRow(p, 53, nil, "translocate")
end
do
    local p = panel(combat, RIGHT_X, 241, 485)      -- anti aim
    title(p, "anti aim", 164, 13)
    checkbox(p, 11, 47, true, "anti aim")
    text(p, "enable", BODY, 43, 47)

    text(p, "pitch", BODY, 11, 77)
    dropdown(p, 109, { "jitter", "up", "down", "zero", "random" }, 1)
    valueSlider(p, 147, "pitch offset", "0", 0.432, -89, 89,
        function(v) return tostring(math.floor(v + 0.5)) end)
    valueSlider(p, 202, "pitch angle", "0" .. deg, 0.574, -180, 180,
        function(v) return math.floor(v + 0.5) .. deg end)

    text(p, "yaw", BODY, 11, 257)
    dropdown(p, 289, { "jitter", "spin", "backwards", "random" }, 1)
    valueSlider(p, 327, "jitter rate", "20 Hz", 0.309, 1, 60,
        function(v) return math.floor(v + 0.5) .. " Hz" end)
    valueSlider(p, 382, "spin speed", "1440" .. deg .. "/s", 1, 0, 1440,
        function(v) return math.floor(v + 0.5) .. deg .. "/s" end)
    valueSlider(p, 437, "yaw angle", "180" .. deg, 1, 0, 180,
        function(v) return math.floor(v + 0.5) .. deg end)
end

---------------------------------------------------------------- mobile toggle button
-- 112x110 @ (225,622)
local toggle = new("ImageButton", {
    Parent = gui,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale((225 + 56) / REF_W, (622 + 55) / REF_H),
    Size = UDim2.fromOffset(112, 110),
    BackgroundColor3 = rgb(14), BorderSizePixel = 0, AutoButtonColor = false,
}, { corner(18) })
scaler(toggle)
new("ImageLabel", {
    Parent = toggle, BackgroundTransparency = 1, Image = IMG.logo,
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(96, 61),
})
toggle.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)
draggable(toggle, toggle)

UserInputService.InputBegan:Connect(function(i, gp)
    if not gp and i.KeyCode == Enum.KeyCode.RightShift then main.Visible = not main.Visible end
end)

return gui
