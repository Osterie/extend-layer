#Requires AutoHotkey v2.0

#Include <ui\util\TreeViewMaker>
#Include <ui\util\TreeViewStructureNode>

#Include <Util\JsonParsing\JXON>
#Include <Util\NetworkUtils\Http\RestClient>
#Include <Util\NetworkUtils\NetworkChecker>
#Include <Util\Errors\NetworkError>

#Include <ui\notesTab\Note>
#Include <ui\notesTab\NoteMapper>
#Include <ui\notesTab\AddNoteDialog>

class NotesTab {

    RestClient := RestClient()  ; Handles HTTP requests

    allNotes := Map()
    allNoteGroups := Map()

    PROFILES := "Profiles"
    KEYBOARD_LAYERS := "Keyboard Layers"
    HOTKEYS := "Hotkeys"
    ADD_EDIT_HOTKEY := "Add/Edit Hotkey"
    ACTION_SETTINGS := "Action Settings"
    KEYBOARD_NAVIGATION := "Keyboard Navigation"
    MENU_BAR := "Menubar"
    MENU_BAR_THEMES := "Themes"
    MENU_BAR_SETTINGS := "Settings"
    MENU_BAR_SUSPENDING_SCRIPT := "Suspending Script"
    BACKUPS := "Backups"
    UPDATES := "Updates"

    LAUNCHING_THE_SCRIPT := "Launching the Script"

    TREE_VIEW_WIDTH := 200

    __New() {
    }

    ; Creates the documentation tab
    createTab(guiToAddTo) {
        this.treeViewMaker_ := TreeViewMaker()
        this.fetchNotes()

        root := this.createTreeView()

        newNotesGroupButton := guiToAddTo.Add("Button", "Section", "New Notes Group")
        newNotesGroupButton.OnEvent("Click", (*) => this.doOpenAddNoteDialog(guiToAddTo))

        newNoteButton := guiToAddTo.Add("Button", "yp", "New Note")

        imageListIcon := 2
        documentationTreeView := this.treeViewMaker_.createElementsForGui(guiToAddTo, root, "Section xs w200 r19 w" .
            this
            .TREE_VIEW_WIDTH, imageListIcon)

        this.notes := guiToAddTo.Add("Edit", "w600 r24 ys", "")
        this.notes.setFont("s16")

        this.treeViewMaker_.AddEventAction("ItemSelect", (*) => this.handleItemFocused())
        this.treeViewMaker_.AddEventAction("Click", (guiControlObject, selectedItemId) => guiControlObject.Modify(
            selectedItemId, "+Expand"))
    }

    doOpenAddNoteDialog(guiToAddTo) {
        selected := this.treeViewMaker_.GetSelectionData()

        fullPath := ""
        folderId := ""

        if (selected.HasProp("FullPath")) {
            fullPath := selected.FullPath
        }

        if (selected.HasProp("Id")) {
            folderId := selected.Id
        }

        if (fullPath = ""){
            MsgBox("Please choose the group to add the note for.")
            return
        }

        addProfileDIalog_ := AddNoteDialog(folderId, fullPath, guiToAddTo.GetHwnd())
        addProfileDIalog_.Show()
    }

    fetchNotes() {
        if (!NetworkChecker.isConnectedToInternet()) {
            throw NetworkError()
        }

        ; Get all groups
        getGroupsResponse := this.RestClient.Get("http://localhost:5166/api/Notes/group")
        if (getGroupsResponse.status != 200) {
            throw NetworkError("Failed to fetch release information. Status: " getGroupsResponse.status)
        }

        notesGroups := getGroupsResponse.objectAsMap

        loop (notesGroups.Length) {
            notesGroupDto := NoteMapper.MapToNoteFolder(notesGroups[A_Index])
            this.allNoteGroups[notesGroupDto.Id] := notesGroupDto
        }

        getNotesResponse := this.RestClient.Get("http://localhost:5166/api/Notes")

        if (getNotesResponse.status != 200) {
            throw NetworkError("Failed to fetch release information. Status: " getNotesResponse.status)
        }

        notes := getNotesResponse.objectAsMap

        loop (notes.Length) {
            noteDto := NoteMapper.MapToNote(notes[A_Index])
            this.allNotes[noteDto.Id] := noteDto
        }
    }

    createTreeView() {

        groupNodes := Map()
        rootNodes := []

        ; ---------------------------------------
        ; Create tree nodes for folders
        ; ---------------------------------------

        for groupId, noteGroup in this.allNoteGroups {
            groupNodes[groupId] := TreeViewStructureNode(noteGroup.Name, [], noteGroup)
        }

        ; ---------------------------------------
        ; Connect parent/child folders
        ; ---------------------------------------

        for groupId, noteGroup in this.allNoteGroups {

            currentNode := groupNodes[groupId]

            if (!noteGroup.ParentId) {

                rootNodes.Push(currentNode)
                continue
            }

            if (groupNodes.Has(noteGroup.ParentId)) {

                parentNode := groupNodes[noteGroup.ParentId]
                parentNode.addChild(currentNode)
            }
        }

        ; ---------------------------------------
        ; Add notes to folders
        ; ---------------------------------------

        for noteId, note in this.allNotes {

            noteNode := TreeViewStructureNode(note.Title, [], note)

            if (groupNodes.Has(note.FolderId)) {

                folderNode := groupNodes[note.FolderId]
                folderNode.addChild(noteNode)
            }
        }

        return rootNodes
    }

    createNotesGroup() {
        createGroupBody := Map()
        createGroupBody["Name"] := "Test create note"
        createGroupBody["ParentId"] := "ajsdf-asdf-asdf-adfs"
        createGroupResponse := this.RestClient.Post("http://localhost:5166/api/Notes/group", createGroupBody)
    }


    handleItemFocused() {

        selected := this.treeViewMaker_.GetSelectionData()

        if (!selected)
            return

        ; Folder
        if (selected.HasProp("FullPath")) {

            this.notes.value := "Folder:`n" selected.FullPath
            return
        }

        ; Note
        if (selected.HasProp("Content")) {
            this.notes.value := selected.Content
            return
        }
    }
}
