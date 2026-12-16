//%attributes = {"invisible":true}
// ----------------------------------------------------
// Method : EDIT
// Created 25/01/07 by vdl
// ----------------------------------------------------
// Modified by: 保坂圭是 (2020/01/28)
// ----------------------------------------------------
// Modified by: vdl (1-9-2020)
// Code rewrites
// ----------------------------------------------------
var $methodName:=Current method name:C684

If (Process number:C372("$"+$methodName)=0)
	
	var $process:=New process:C317($methodName; 0; "$"+$methodName; *)
	
	return 
	
End if 

// Install menu bar
var $menuHandle:=Formula:C1597(menuHandle).source

// File menu
var $menuFile:=cs:C1710.ui.menu.new().file()

// Insert custom elements at the beginning
$menuFile.append("CommonMenuItemNew"; "newItem"; 0).method($menuHandle).shortcut("N")\
.append("CommonMenuItemOpen"; "open"; 1).method($menuHandle).shortcut("N"; Option key mask:K16:7)\
.line(2)\
.append("CommonMenuItemSave"; "save"; 3).method($menuHandle).shortcut("S")\
.append("CommonMenuItemRevertToSave"; "save"; 4).method($menuHandle)\
.line(5)\
.append("CommonMenuItemClose"; "close"; 6).method($menuHandle).shortcut("W")

// Edit menu
var $menuEdit:=cs:C1710.ui.menu.new().edit()

cs:C1710.ui.menuBar.new(New collection:C1472(\
"CommonMenuFile"; $menuFile; \
"CommonMenuEdit"; $menuEdit)).set()

var $file:=File:C1566(Get 4D folder:C485+"4DPop_Bookmarks.xml"; fk platform path:K87:2)

If ($file.exists=False:C215)
	
	// Get default
	var $xml:=File:C1566(Localized document path:C1105("DefaultBookmarks.xml"); fk platform path:K87:2).getText()
	
Else 
	
	$xml:=$file.getText()
	
End if 

var $root:=DOM Parse XML variable:C720($xml)

If (Bool:C1537(OK))
	
	var $winRef:=Open form window:C675("EDIT"; Plain form window:K39:10; Horizontally centered:K39:1; Vertically centered:K39:4; *)
	
	DIALOG:C40("EDIT")
	CLOSE WINDOW:C154
	
	DOM EXPORT TO FILE:C862($root; $file.platformPath)
	DOM CLOSE XML:C722($root)
	
End if 