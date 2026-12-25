#Requires AutoHotkey v2.0

class NoteFolderModel {

    id := ""
    name := ""
    parentId := ""
    fullPath := ""

    __New(id_, name_, parentId_, fullPath_) {
        this.id := id_
        this.name := name_
        this.parentId := parentId_
        this.fullPath := fullPath_
    }
}
