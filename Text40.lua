local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

-- =========================
-- Activar automáticamente los ESP
-- =========================
local ActiveESPs = {
    ItemsRoot = true,    -- solo roots normales, sin tocar PaintBuckets
    DoorsCore = true,    -- cores de puertas
    Monsters = true,     -- monstruos
    PaintBuckets = true  -- pinturas
}

-- =========================
-- Función auxiliar distancia
-- =========================
local function getDistance(pos1, pos2)
    return (pos1 - pos2).Magnitude
end

-- =========================
-- Función para remover ESP por tipo
-- =========================
local function RemoveESP(name)
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj.Name == "EspBox" and obj:IsA("BoxHandleAdornment") then
            if (name == "ItemsRoot" and obj.Adornee:IsDescendantOf(Workspace.GameplayAssets.Items) and not obj.Adornee:IsDescendantOf(Workspace.GameplayAssets.Items.Normal.PaintBucket)) or
               (name == "DoorsCore" and obj.Adornee:IsDescendantOf(Workspace.GameplayParts.Doors.Normal.Paintable)) or
               (name == "Monsters" and obj.Adornee:IsDescendantOf(Workspace.GameplayAssets.Monsters)) or
               (name == "PaintBuckets" and obj.Adornee:IsDescendantOf(Workspace.GameplayAssets.Items.Normal.PaintBucket)) then
                obj:Destroy()
            end
        elseif obj:IsA("BillboardGui") and obj.Name == "BillobardEsp" then
            if (name == "ItemsRoot" and obj.Parent:IsDescendantOf(Workspace.GameplayAssets.Items) and not obj.Parent:IsDescendantOf(Workspace.GameplayAssets.Items.Normal.PaintBucket)) or
               (name == "DoorsCore" and obj.Parent:IsDescendantOf(Workspace.GameplayParts.Doors.Normal.Paintable)) or
               (name == "Monsters" and obj.Parent:IsDescendantOf(Workspace.GameplayAssets.Monsters)) or
               (name == "PaintBuckets" and obj.Parent:IsDescendantOf(Workspace.GameplayAssets.Items.Normal.PaintBucket)) then
                obj:Destroy()
            end
        end
    end
end

-- =========================
-- Función principal de ESP
-- =========================
local function CreateESP()
    local character = LocalPlayer.Character
    local localRoot = character and character:FindFirstChild("HumanoidRootPart")
    if not localRoot then return end

    -- ====== Items Root (sin PaintBuckets) ======
    if ActiveESPs.ItemsRoot then
        for _, part in pairs(Workspace.GameplayAssets.Items:GetDescendants()) do
            if part.Name == "Root" and part:IsA("BasePart") and not part:FindFirstChild("EspBox") then
                if part:IsDescendantOf(Workspace.GameplayAssets.Items.Normal.PaintBucket) then continue end

                local esp = Instance.new("BoxHandleAdornment")
                esp.Adornee = part
                esp.Size = Vector3.new(1,1,1)
                esp.Transparency = 0.35
                esp.Color3 = Color3.fromRGB(255,48,48)
                esp.AlwaysOnTop = true
                esp.ZIndex = 10
                esp.Name = "EspBox"
                esp.Parent = part

                local gui = Instance.new("BillboardGui", part)
                gui.Name = "BillobardEsp"
                gui.AlwaysOnTop = true
                gui.LightInfluence = 1
                gui.Size = UDim2.new(0,40,0,40)
                gui.StudsOffset = Vector3.new(0,2,0)

                local txt = Instance.new("TextLabel", gui)
                txt.BackgroundTransparency = 1
                txt.Size = UDim2.new(1,0,1,0)
                txt.TextColor3 = Color3.new(1,0,0)
                txt.TextStrokeTransparency = 0
                txt.TextWrapped = false

                spawn(function()
                    while part.Parent and ActiveESPs.ItemsRoot and localRoot.Parent do
                        txt.Text = part.Parent.Name .. " (" .. math.floor(getDistance(localRoot.Position, part.Position)) .. ")"
                        task.wait()
                        localRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    end
                    if esp then esp:Destroy() end
                    if gui then gui:Destroy() end
                end)
            end
        end
    end

    -- ====== Doors Core ======
    if ActiveESPs.DoorsCore then
        for _, part in pairs(Workspace.GameplayParts.Doors.Normal.Paintable:GetDescendants()) do
            if part.Name == "Core" and part:IsA("BasePart") and not part:FindFirstChild("EspBox") then
                local color = Color3.fromRGB(255,255,255)
                local surf = part:FindFirstChild("SurfaceGui")
                if surf and surf:FindFirstChild("Color") then
                    color = surf.Color.TextColor3
                end

                local esp = Instance.new("BoxHandleAdornment")
                esp.Adornee = part
                esp.Size = Vector3.new(1,12,12)
                esp.Transparency = 0.35
                esp.Color3 = color
                esp.AlwaysOnTop = true
                esp.ZIndex = 10
                esp.Name = "EspBox"
                esp.Parent = part

                local gui = Instance.new("BillboardGui", part)
                gui.Name = "BillobardEsp"
                gui.AlwaysOnTop = true
                gui.LightInfluence = 1
                gui.Size = UDim2.new(0,40,0,40)
                gui.StudsOffset = Vector3.new(0,2,0)

                local txt = Instance.new("TextLabel", gui)
                txt.BackgroundTransparency = 1
                txt.Size = UDim2.new(1,0,1,0)
                txt.TextColor3 = color
                txt.TextStrokeTransparency = 0
                txt.TextWrapped = false

                spawn(function()
                    while part.Parent and ActiveESPs.DoorsCore and localRoot.Parent do
                        txt.Text = part.Parent.Name .. " (" .. math.floor(getDistance(localRoot.Position, part.Position)) .. ")"
                        task.wait()
                        localRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    end
                    if esp then esp:Destroy() end
                    if gui then gui:Destroy() end
                end)
            end
        end
    end

    -- ====== Monsters ======
    if ActiveESPs.Monsters then
        for _, mon in pairs(Workspace.GameplayAssets.Monsters:GetChildren()) do
            local rootPart = mon:FindFirstChild("HumanoidRootPart")
            if rootPart and not rootPart:FindFirstChild("EspBox") then
                local esp = Instance.new("BoxHandleAdornment")
                esp.Adornee = rootPart
                esp.Size = Vector3.new(5,15,2)
                esp.Transparency = 0.35
                esp.Color3 = Color3.fromRGB(0,0,0)
                esp.AlwaysOnTop = true
                esp.ZIndex = 10
                esp.Name = "EspBox"
                esp.Parent = rootPart

                local gui = Instance.new("BillboardGui", rootPart)
                gui.Name = "BillobardEsp"
                gui.AlwaysOnTop = true
                gui.LightInfluence = 1
                gui.Size = UDim2.new(0,40,0,40)
                gui.StudsOffset = Vector3.new(0,2,0)

                local txt = Instance.new("TextLabel", gui)
                txt.BackgroundTransparency = 1
                txt.Size = UDim2.new(1,0,1,0)
                txt.TextColor3 = Color3.new(1,1,1)
                txt.TextStrokeTransparency = 0
                txt.TextWrapped = false

                spawn(function()
                    while mon.Parent and ActiveESPs.Monsters and localRoot.Parent do
                        txt.Text = mon.Name .. " (" .. math.floor(getDistance(localRoot.Position, rootPart.Position)) .. ")"
                        task.wait()
                        localRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    end
                    if esp then esp:Destroy() end
                    if gui then gui:Destroy() end
                end)
            end
        end
    end

    -- ====== Paint Buckets ======
    if ActiveESPs.PaintBuckets then
        for _, part in pairs(Workspace.GameplayAssets.Items.Normal.PaintBucket:GetDescendants()) do
            if part.Name == "Paint" and not part.Parent:FindFirstChild("EspBox") then
                local esp = Instance.new("BoxHandleAdornment")
                esp.Adornee = part.Parent
                esp.Size = Vector3.new(1.5,1.8,1.5)
                esp.Transparency = 0.35
                esp.Color3 = part.Color
                esp.AlwaysOnTop = true
                esp.ZIndex = 10
                esp.Name = "EspBox"
                esp.Parent = part.Parent

                local gui = Instance.new("BillboardGui", part.Parent)
                gui.Name = "BillobardEsp"
                gui.AlwaysOnTop = true
                gui.LightInfluence = 1
                gui.Size = UDim2.new(0,40,0,40)
                gui.StudsOffset = Vector3.new(0,2,0)

                local txt = Instance.new("TextLabel", gui)
                txt.BackgroundTransparency = 1
                txt.Size = UDim2.new(1,0,1,0)
                txt.TextColor3 = part.Color
                txt.TextStrokeTransparency = 0
                txt.TextWrapped = false

                spawn(function()
                    while part.Parent and ActiveESPs.PaintBuckets and localRoot.Parent do
                        txt.Text = part.Parent.Name .. " (" .. math.floor(getDistance(localRoot.Position, part.Position)) .. ")"
                        task.wait()
                        localRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
                    end
                    if esp then esp:Destroy() end
                    if gui then gui:Destroy() end
                end)
            end
        end
    end
end

-- =========================
-- Loop principal para ESP dinámico
-- =========================
RunService.Heartbeat:Connect(function()
    CreateESP()
end)

-- =========================
-- Reconectar ESP al respawnear
-- =========================
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1)
end)
