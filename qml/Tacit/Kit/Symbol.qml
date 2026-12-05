// SPDX-License-Identifier: LGPL-3.0-or-later
import QtQuick

// One of Tacit's symbols, by name. Sizes: Kit.tokens.icon (rail 17, rows and tools 20, back and forward 22).
Text {
    id: symbol
    property bool filled: false
    property int size: Kit.tokens.icon.row

    color: Kit.tokens.inkSec
    font.family: filled ? Kit.symbolFill.name : Kit.symbolLine.name
    font.pixelSize: size
    font.hintingPreference: Font.PreferNoHinting
    renderType: Text.NativeRendering
    width: size
    height: size
    // as high as it is drawn, not the font's taller line, so a symbol in a layout is no higher than its size: the
    // padding takes the difference off evenly, and the glyph stays centred where it was
    topPadding: (size - Math.ceil(metrics.height)) / 2
    bottomPadding: topPadding
    horizontalAlignment: Text.AlignHCenter
    verticalAlignment: Text.AlignVCenter
    Accessible.ignored: true

    FontMetrics { id: metrics; font: symbol.font }
}
