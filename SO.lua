
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

task.wait(1)

local screenWidth = workspace.CurrentCamera.ViewportSize.X
local isPhone = screenWidth < 500

local old = playerGui:FindFirstChild("StripMenuGUI")
if old then old:Destroy() end

local sg = Instance.new("ScreenGui")
sg.Name = "StripMenuGUI"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.Parent = playerGui

local MW = isPhone and 260 or 290
local MH = isPhone and 380 or 420
local FS = isPhone and 14 or 16
local BH = isPhone and 42 or 38

local mf = Instance.new("Frame")
mf.Size = UDim2.new(0, MW, 0, MH)
mf.Position = UDim2.new(0.5, -MW/2, 0.5, -MH/2)
mf.BackgroundColor3 = Color3.fromRGB(25,25,25)
mf.BorderSizePixel = 0
mf.Visible = false
mf.ZIndex = 100
mf.Active = true
mf.Draggable = true
mf.ClipsDescendants = true
mf.Parent = sg

local stroke = Instance.new("UIStroke", mf)
stroke.Color = Color3.fromRGB(255,120,0)
stroke.Thickness = 2
Instance.new("UICorner", mf).CornerRadius = UDim.new(0,10)

local tb = Instance.new("Frame", mf)
tb.Size = UDim2.new(1,0,0,38)
tb.BackgroundColor3 = Color3.fromRGB(35,35,35)
tb.BorderSizePixel = 0
Instance.new("UICorner", tb).CornerRadius = UDim.new(0,10)
local tbb = Instance.new("Frame", tb)
tbb.Size = UDim2.new(1,0,0,10)
tbb.Position = UDim2.new(0,0,1,-10)
tbb.BackgroundColor3 = Color3.fromRGB(35,35,35)
tbb.BorderSizePixel = 0

local tl = Instance.new("TextLabel", tb)
tl.Size = UDim2.new(1,-45,1,0)
tl.Position = UDim2.new(0,12,0,0)
tl.BackgroundTransparency = 1
tl.Text = "Одну"
tl.TextColor3 = Color3.fromRGB(255,255,255)
tl.Font = Enum.Font.GothamBold
tl.TextSize = FS
tl.TextXAlignment = Enum.TextXAlignment.Left

local cb = Instance.new("TextButton", tb)
cb.Size = UDim2.new(0,28,0,28)
cb.Position = UDim2.new(1,-34,0.5,-14)
cb.BackgroundColor3 = Color3.fromRGB(200,50,50)
cb.Text = "X"
cb.TextColor3 = Color3.fromRGB(255,255,255)
cb.Font = Enum.Font.GothamBold
cb.TextSize = 15
cb.BorderSizePixel = 0
cb.ZIndex = 2
Instance.new("UICorner", cb).CornerRadius = UDim.new(0,14)

local tgl = Instance.new("TextLabel", mf)
tgl.Size = UDim2.new(1,-20,0,18)
tgl.Position = UDim2.new(0,10,0,40)
tgl.BackgroundTransparency = 1
tgl.TextColor3 = Color3.fromRGB(255,180,60)
tgl.Font = Enum.Font.GothamSemibold
tgl.TextSize = FS-1
tgl.TextXAlignment = Enum.TextXAlignment.Left

local stripAll = Instance.new("TextButton", mf)
stripAll.Size = UDim2.new(1,-20,0,30)
stripAll.Position = UDim2.new(0,10,0,60)
stripAll.BackgroundColor3 = Color3.fromRGB(200,60,60)
stripAll.Text = "ВСЁ"
stripAll.TextColor3 = Color3.fromRGB(255,255,255)
stripAll.Font = Enum.Font.GothamBold
stripAll.TextSize = 13
stripAll.BorderSizePixel = 0
Instance.new("UICorner", stripAll).CornerRadius = UDim.new(0,6)

local returnBtn = Instance.new("TextButton", mf)
returnBtn.Size = UDim2.new(1,-20,0,30)
returnBtn.Position = UDim2.new(0,10,0,93)
returnBtn.BackgroundColor3 = Color3.fromRGB(60,140,60)
returnBtn.Text = "ВЕРНУТЬ"
returnBtn.TextColor3 = Color3.fromRGB(255,255,255)
returnBtn.Font = Enum.Font.GothamBold
returnBtn.TextSize = 13
returnBtn.BorderSizePixel = 0
Instance.new("UICorner", returnBtn).CornerRadius = UDim.new(0,6)

local sf = Instance.new("ScrollingFrame", mf)
sf.Size = UDim2.new(1,-10,1,-155)
sf.Position = UDim2.new(0,5,0,126)
sf.BackgroundColor3 = Color3.fromRGB(20,20,20)
sf.BorderSizePixel = 0
sf.ScrollBarThickness = 8
sf.ScrollBarImageColor3 = Color3.fromRGB(255,120,0)
sf.CanvasSize = UDim2.new(0,0,0,0)
sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
sf.ScrollingDirection = Enum.ScrollingDirection.Y
sf.ZIndex = 1
Instance.new("UICorner", sf).CornerRadius = UDim.new(0,6)

local uil = Instance.new("UIListLayout", sf)
uil.Padding = UDim.new(0,4)
uil.HorizontalAlignment = Enum.HorizontalAlignment.Center
uil.SortOrder = Enum.SortOrder.LayoutOrder
local uip = Instance.new("UIPadding", sf)
uip.PaddingTop = UDim.new(0,5)
uip.PaddingBottom = UDim.new(0,5)
uip.PaddingLeft = UDim.new(0,5)
uip.PaddingRight = UDim.new(0,5)

local curTarg = nil
local curType = ""
local curPlayer = nil
local curName = ""

-- Локальное хранилище снятой одежды (только для вас)
local removedClothes = {}

local function norm(s)
    return string.lower(string.gsub(s or "","%s",""))
end
local function has(s, sub)
    return string.find(norm(s), norm(sub), 1, true) ~= nil
end
local function isHead(name)
    local n = string.lower(name or "")
    return n:find("hair") or n:find("head") or n:find("face")
    or n:find("earring") or n:find("ear") or n:find("eye")
    or n:find("brow") or n:find("hat") or n:find("cap")
    or n:find("glass") or n:find("mask") or n:find("nose")
    or n:find("mouth") or n:find("beard") or n:find("mesh")
    or n:find("lash")
end

local function getCategory(name)
    local n = string.lower(name or "")
    if n:find("shoe") or n:find("boot") or n:find("sneaker") or n:find("foot") or n:find("sandal") or n:find("heel") then
        return "Обувь", "👟"
    elseif n:find("pant") or n:find("jean") or n:find("short") or n:find("legging") or n:find("bottom") or n:find("trouser") then
        return "Штаны", "👖"
    elseif n:find("hoodie") or n:find("jacket") or n:find("coat") or n:find("sweater") or n:find("outerwear") then
        return "Куртка", "🧥"
    elseif n:find("shirt") or n:find("top") or n:find("tee") then
        return "Рубашка", "👔"
    elseif n:find("dress") or n:find("skirt") then
        return "Платье", "👗"
    elseif n:find("bag") or n:find("backpack") then
        return "Сумка", "🎒"
    elseif n:find("belt") or n:find("waist") then
        return "Пояс", "🪢"
    elseif n:find("tail") then
        return "Хвост", "🦊"
    elseif n:find("wing") then
        return "Крылья", "🪽"
    else
        return "Одежда", "👕"
    end
end

-- Проверка, можно ли снять предмет
local function canRemove(obj)
    if not (obj:IsA("Accessory") or obj:IsA("Clothing")) then return false end
    if isHead(obj.Name) then return false end
    if obj:IsA("Shirt") or obj:IsA("Pants") or obj:IsA("ShirtGraphic") then return false end
    return true
end

local function makeItem(acc)
    local cat, icon = getCategory(acc.Name)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1,-6,0,BH)
    btn.BackgroundColor3 = Color3.fromRGB(45,45,45)
    btn.TextColor3 = Color3.fromRGB(255,255,255)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = FS
    btn.Text = icon .. "  " .. cat
    btn.BorderSizePixel = 0
    btn.ZIndex = 2
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,8)

    btn.MouseButton1Click:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(100,180,100)
        task.wait(0.15)
        btn.BackgroundColor3 = Color3.fromRGB(45,45,45)

        -- Локальное снятие (видно только вам)
        if acc.Parent then
            if not removedClothes[curTarg] then removedClothes[curTarg] = {} end
            table.insert(removedClothes[curTarg], acc:Clone())
            acc:Destroy()
        end

        btn:Destroy()
        local any = false
        for _,c in pairs(sf:GetChildren()) do
            if c:IsA("TextButton") then any = true break end
        end
        if not any then
            local emp = Instance.new("TextLabel", sf)
            emp.Size = UDim2.new(1,0,0,25)
            emp.BackgroundTransparency = 1
            emp.Text = "Всё снято"
            emp.TextColor3 = Color3.fromRGB(100,255,100)
            emp.Font = Enum.Font.Gotham
            emp.TextSize = FS
        end
    end)
    btn.Parent = sf
end

function updList(char)
    for _,c in pairs(sf:GetChildren()) do
        if c:IsA("TextButton") or c.Name == "EmptyLabel" then c:Destroy() end
    end
    if not char or not char:FindFirstChildOfClass("Humanoid") then return end
    local found = 0
    for _,c in pairs(char:GetDescendants()) do
        if canRemove(c) then
            makeItem(c)
            found = found + 1
        end
    end
    if found == 0 then
        local emp = Instance.new("TextLabel", sf)
        emp.Size = UDim2.new(1,0,0,25)
        emp.BackgroundTransparency = 1
        emp.Text = "Нет вещей"
        emp.TextColor3 = Color3.fromRGB(150,150,150)
        emp.Font = Enum.Font.Gotham
        emp.TextSize = FS
        emp.Name = "EmptyLabel"
    end
    sf.CanvasPosition = Vector2.new(0,0)
end

local function showMenu(char, dn, tt, tp)
    if char and char:FindFirstChildOfClass("Humanoid") then
        curTarg = char; curType = tt or ""; curPlayer = tp; curName = dn or char.Name
        tgl.Text = curName; mf.Visible = true; updList(char)
    else
        curTarg = nil; curType = ""; curPlayer = nil; curName = ""
        tgl.Text = ""; mf.Visible = false
    end
end

local function findTarg(s)
    for _,p in pairs(Players:GetPlayers()) do
        if p ~= player then
            if norm(p.Name)==norm(s) or has(p.Name,s) or has(p.DisplayName,s) or tostring(p.UserId)==s then
                if p.Character then return p.Character, p.DisplayName, "Player", p end
            end
        end
    end
    for _,o in pairs(workspace:GetDescendants()) do
        if o:IsA("Model") and o:FindFirstChildOfClass("Humanoid") then
            local id = o:GetAttribute("NpcID")
            if (id and tostring(id)==s) or norm(o.Name)==norm(s) or has(o.Name,s) then
                return o, o.Name, "NPC", nil
            end
        end
    end
    return nil
end

cb.MouseButton1Click:Connect(function() showMenu(nil) end)

stripAll.MouseButton1Click:Connect(function()
    if not curTarg or not curTarg:FindFirstChildOfClass("Humanoid") then return end
    if not removedClothes[curTarg] then removedClothes[curTarg] = {} end
    for _, c in pairs(curTarg:GetDescendants()) do
        if canRemove(c) then
            table.insert(removedClothes[curTarg], c:Clone())
            c:Destroy()
        end
    end
    task.wait(0.1)
    updList(curTarg)
end)

returnBtn.MouseButton1Click:Connect(function()
    if not curTarg then return end
    if removedClothes[curTarg] then
        for _, item in pairs(removedClothes[curTarg]) do
            item:Clone().Parent = curTarg
        end
        removedClothes[curTarg] = nil
    end
    task.wait(0.1)
    if curTarg:FindFirstChildOfClass("Humanoid") then updList(curTarg) end
end)

player.Chatted:Connect(function(msg)
    local cmd = string.lower(msg)
    if cmd == "/unhep" then showMenu(nil) return end
    if cmd == "/allhep" then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= player and p.Character then
                local char = p.Character
                if not removedClothes[char] then removedClothes[char] = {} end
                for _, c in pairs(char:GetDescendants()) do
                    if canRemove(c) then
                        table.insert(removedClothes[char], c:Clone())
                        c:Destroy()
                    end
                end
            end
        end
        for _, o in pairs(workspace:GetDescendants()) do
            if o:IsA("Model") and o:FindFirstChildOfClass("Humanoid") then
                if not Players:GetPlayerFromCharacter(o) then
                    if not removedClothes[o] then removedClothes[o] = {} end
                    for _, c in pairs(o:GetDescendants()) do
                        if canRemove(c) then
                            table.insert(removedClothes[o], c:Clone())
                            c:Destroy()
                        end
                    end
                end
            end
        end
        return
    end
    if string.sub(cmd,1,5) == "/hep " then
        local s = string.sub(msg,6)
        local c,dn,tt,tp = findTarg(s)
        if c then showMenu(c,dn,tt,tp)
        else tgl.Text = "Нет: "..s mf.Visible = true updList(nil) end
    end
end)

