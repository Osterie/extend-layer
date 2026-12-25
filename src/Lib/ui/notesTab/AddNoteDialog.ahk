#Requires AutoHotkey v2.0

#Include <ui\Util\DomainSpecificGui>

#Include <Util\JsonParsing\JXON>
#Include <Util\NetworkUtils\Http\RestClient>
#Include <Util\NetworkUtils\NetworkChecker>
#Include <Util\Errors\NetworkError>

class AddNoteDialog extends DomainSpecificGui {

    RestClient := RestClient()  ; Handles HTTP requests
    folderId := ""
    fullPath := ""

    addNoteButton := ""

    __New(folderId_, fullPath_, ownerHwnd := "") {
        Super.__New("+Resize", "Add Note")
        this.SetFont("s10")
        this.SetOwner(ownerHwnd)
        
        this.folderId := folderId_
        this.fullPath := fullPath_

        this.Create()
    }

    Create() {

        this.Add("Text", "w180 ym", "Add Note to: " . this.fullPath)

        this.Add("Text", "w180 ym", "Name of Note:")
        this.noteName := this.Add("Edit", "r1 w180 xp yp+25", "")
        this.noteName.OnEvent("Change", (*) => this.HandleInputFieldChange(this.noteName.Text))

        this.addNoteButton := this.Add("Button", "Default w150 xp yp+50", "&Add Note")
        this.addNoteButton.OnEvent("Click", (*) => this.handleAddNote())
        this.DisableAddNoteButton()

        cancelButton := this.Add("Button", "w90 yp ", "&Cancel")
        cancelButton.OnEvent("Click", (*) => this.destroy())
    }

    handleAddNote() {
        note := this.noteName.Value

        this.createNote(note)

        this.destroy()
    }

    createNote(note) {
        createNoteBody := Map()
        createNoteBody["Title"] := note
        createNoteBody["Content"] := ""
        createNoteBody["FolderId"] := this.folderId
        createNotesResponse := this.RestClient.Post("http://localhost:5166/api/Notes", createNoteBody)
    }

    HandleInputFieldChange(profileNameFieldText) {
        if (profileNameFieldText != "") {
            this.EnableAddNoteButton()
        } else {
            this.DisableAddNoteButton()
        }
    }

    DisableAddNoteButton() {
        this.addNoteButton.Opt("+Disabled")
    }

    EnableAddNoteButton() {
        this.addNoteButton.Opt("-Disabled")
    }
}
