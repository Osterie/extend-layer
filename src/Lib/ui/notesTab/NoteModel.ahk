#Requires AutoHotkey v2.0

class NoteModel {

    id := ""
    title := ""
    content := ""
    folderId := ""

    __New(id_, title_, content_, folderId_) {
        this.id := id_
        this.title := title_
        this.content := content_
        this.folderId := folderId_
    }
}
