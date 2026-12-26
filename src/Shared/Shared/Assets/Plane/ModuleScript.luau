local module = {}


for i, asset in workspace.Plane:GetChildren() do
	if (asset ~= workspace.Plane.PrimaryPart and asset ~= workspace.Plane.ModuleScript) then
		if (asset:FindFirstChildWhichIsA("WeldConstraint")) then
			asset:FindFirstChildWhichIsA("WeldConstraint"):Destroy()
		end
		
		local NewWeld = Instance.new("WeldConstraint")
		NewWeld.Part0 = workspace.Plane.PrimaryPart
		NewWeld.Part1 = asset
		NewWeld.Parent = workspace.Plane.PrimaryPart
		asset.Anchored = false
		
	end
end
return module
