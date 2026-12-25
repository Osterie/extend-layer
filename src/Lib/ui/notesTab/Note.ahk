#Requires AutoHotkey v2.0

#Include <ui\util\components\Edit>

class Note {

    __New(guiToAddTo) {
        this.create(guiToAddTo)
    }

    create(guiToAddTo) {
        Edit(guiToAddTo, 200, "Hello this is a test!")
    }
}
