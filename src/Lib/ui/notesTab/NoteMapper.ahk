#Requires AutoHotkey v2.0

#Include <ui\notesTab\NoteFolderModel>
#Include <ui\notesTab\NoteModel>

class NoteMapper {

    static MapToNote(data) {
        id := data.Has("id") ? data["id"] : ""
        title := data.Has("title") ? data["title"] : ""
        content := data.Has("content") ? data["content"] : ""
        folderId := data.Has("folderId") ? data["folderId"] : ""

        return NoteModel(id, title, content, folderId)
    }

    static MapToNoteFolder(data) {
        id := data.Has("id") ? data["id"] : ""
        name := data.Has("name") ? data["name"] : ""
        parentId := data.Has("parentId") ? data["parentId"] : ""
        fullPath := data.Has("fullPath") ? data["fullPath"] : ""

        return NoteFolderModel(id, name, parentId, fullPath)
    }

}
